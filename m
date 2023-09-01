From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-terminal: no sixel support
Date: Fri, 01 Sep 2023 21:35:19 +0000
Message-ID: <252845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252845
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to the [xfce4-terminal v1.1.0 changelogs](https://gitlab.xfce.org/apps/xfce4-terminal/-/blob/xfce4-terminal-1.1.0/NEWS#L39) ,sixel is supported, but it doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install xfce.xfce4-terminal  and lsix
2. Run xfce4-terminal
3. Inside the terminal run lsix

### Expected behavior
Lsix should say sixel is supported.

### Screenshots with actual result

![](https://i.imgur.com/60pdSIo.png)

### Additional context
Maybe vte should be built with an additional flag, `-Dsixel=true` to fix this issue?

### Notify maintainers

vte: @bobby285271 @romildo @muscaln
xfce: @astsmtl @antono

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.49, NixOS, 23.11 (Tapir), 23.11pre520402.e7f38be3775b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos, stable-23.05"`
 - channels(gep): `"nixpkgs"`
 - nixpkgs: `/home/gep/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252845
