From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dive: Nix version does not react to keyboard input
Date: Tue, 02 May 2023 10:44:50 +0000
Message-ID: <229455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229455
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running dive version that's in nixpkgs will bring you to initial screen, but program does not react to any input, not even CTRL+C. I have to kill the process by closing terminal tab. This works fine when using version from homebrew.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#dive busybox`
2. Press ctrl+c

### Expected behavior
Input should work. Software shouldn't be frozen.

### Notify maintainers
@marsam @spacekookie @SuperSandro2000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixpkgs"`
 - channels(gostrolucky): `"darwin, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229455
