From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add init.lua support to neovim
Date: Sat, 21 Jan 2023 21:17:40 +0000
Message-ID: <211998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211998
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Neovim now supports both init.lua and init.vim. I would like nixpkgs neovim wrapper pkgs/applications/editors/neovim/wrapper.nix to default to init.lua as the support for lua is now quite good and covers most of vimscript commands. 
What it means in practice:
Next to extraConfig (we want to maintain vimscript support), accept "extraLuaConfig" 
in neovim.passthrough.initRc, use lua instead of vimscript 

I am unlikely to implement this anytime soon so anyone interested feel free to pick it up.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211998
