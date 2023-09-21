From: "heyzec" <heyzec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: waypaper missing killall dependency
Date: Thu, 21 Sep 2023 14:32:20 +0000
Message-ID: <256504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256504
X-GitHub-Login: heyzec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`waypaper` is missing `killall` command dependency and will fail to update wallpaper without it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On a system without `killall`, `nix-shell -p waypaper`
2. Choose any background
3. Wallpaper is not changed. `Error changing wallpaper: [Errno 2] No such file or directory: 'killall'` on stdout

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@totalchaos05

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.11 (Tapir), 23.11.20230917.970a59b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager-23.05.tar.gz, nixos, nixpkgs"`
 - channels(heyzec): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256504
