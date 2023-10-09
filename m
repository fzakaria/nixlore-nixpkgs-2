From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Visual studio code (vscode) only show a blank window after a recent update
Date: Mon, 09 Oct 2023 07:20:52 +0000
Message-ID: <259929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259929
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
After a recent update, the `vscode`  only show a blank window after started.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p vscode`
2. `code --disable-extensions`

A blank window is shown, and you cannot input any character.

### Expected behavior
A clear and concise description of what you expected to happen.
it show work normally

### Screenshots
If applicable, add screenshots to help explain your problem.
![Screenshot from 2023-10-09 15-18-40](https://github.com/NixOS/nixpkgs/assets/2651231/f3f62fa0-109c-4237-8248-258ef2d4727b)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11pre533189.87828a0e03d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(user): `"home-manager"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259929
