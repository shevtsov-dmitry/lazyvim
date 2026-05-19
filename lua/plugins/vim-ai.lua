-- ~/.config/nvim/lua/plugins/vim-ai.lua
return {
  {
    "madox2/vim-ai",
    config = function()
      -- =========================
      -- 🔌 LOCAL SERVER (your setup)
      -- =========================
      vim.g.vim_ai_chat = {
        provider = "openai",
        options = {
          endpoint_url = "http://127.0.0.1:8080/v1/chat/completions",
          model = "Qwen/Qwen2.5-Coder-7B-Instruct-GGUF:Q4_K_M",
          auth_type = "none", -- IMPORTANT for local server
          stream = 1,
          temperature = 0.3,
          request_timeout = 60,
        },
        ui = {
          open_chat_command = "preset_right", -- like Continue sidebar feel
          paste_mode = 1,
        },
      }

      vim.g.vim_ai_edit = {
        provider = "openai",
        options = {
          endpoint_url = "http://127.0.0.1:8080/v1/chat/completions",
          model = "Qwen/Qwen2.5-Coder-7B-Instruct-GGUF:Q4_K_M",
          auth_type = "none",
          stream = 1,
          temperature = 0.2,
          request_timeout = 60,
          selection_boundary = "#####",
        },
        ui = {
          paste_mode = 1,
        },
      }

      vim.g.vim_ai_complete = {
        provider = "openai",
        options = {
          endpoint_url = "http://127.0.0.1:8080/v1/chat/completions",
          model = "Qwen/Qwen2.5-Coder-7B-Instruct-GGUF:Q4_K_M",
          auth_type = "none",
          stream = 1,
          temperature = 0.2,
        },
      }

      -- token not needed for local server
      vim.g.vim_ai_token_file_path = ""

      -- =========================
      -- 🧠 CONTINUE-LIKE KEYMAPS
      -- =========================

      local map = vim.keymap.set

      -- ✏️ EDIT (like Continue "Edit selection")
      map("v", "<leader>ae", ":AIEdit ", { desc = "AI Edit selection" })

      -- 💬 CHAT (like Continue chat)
      map("n", "<leader>ac", ":AIChat<CR>", { desc = "AI Chat" })
      map("v", "<leader>ac", ":AIChat<CR>", { desc = "AI Chat with selection" })

      -- ⚡ QUICK FIX (no prompt, just transform selection)
      map("v", "<leader>af", ":AIEdit fix and improve this code<CR>", { desc = "AI Fix code" })

      -- 🔁 redo last AI action
      map("n", "<leader>ar", ":AIRedo<CR>", { desc = "AI Redo" })

      -- ⛔ stop generation
      map("n", "<leader>as", ":AIStopChat<CR>", { desc = "Stop AI" })
    end,
  },
}
