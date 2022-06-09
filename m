From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Comment.nvim doesn't work when lazyloaded
Date: Thu, 09 Jun 2022 21:11:04 +0000
Message-ID: <177092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177092
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
When I try to use Comment.nvim in Neovim, the keybindings do nothing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Neovim with the plugin `comment-nvim` via Nix.
2. Call the setup function for Comment.nvim.
3. Press `gcc` in a plaintext file.

### Expected behavior
A clear and concise description of what you expected to happen.
When I press the keybind `gcc`, the selected line should be commented in Neovim.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
This plugin works on Arch Linux with Packer.nvim, but not on NixOS with Nix.

### Notify maintainers

@QuantMint

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
these 2 paths will be fetched (0.07 MiB download, 0.34 MiB unpacked):
  /nix/store/6pkx11fz05v4m8jgx76y1q1ri6llpf3i-bash-interactive-5.1-p16-dev
  /nix/store/ypszvxqskanxpxplcda0pfa6kmj2yjy0-stdenv-linux
copying path '/nix/store/6pkx11fz05v4m8jgx76y1q1ri6llpf3i-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ypszvxqskanxpxplcda0pfa6kmj2yjy0-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11pre384129.e0169d7a9d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177092
