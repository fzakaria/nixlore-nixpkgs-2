From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pureref
Date: Mon, 21 Aug 2023 09:19:11 +0000
Message-ID: <250520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250520
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add **pureref** package to either home-manager or configuration.nix.
2. Try to build with **sudo nixos-rebuild switch**.

### Build log

```
error: builder for '/nix/store/49an4n3jhr6b95vka6bdhj23nkvbznay-PureRef-1.11.1_x64.Appimage.drv' failed with exit code 1;
       > ***
       > Unfortunately, we cannot download file PureRef-1.11.1_x64.Appimage automatically.
       > Please go to https://www.pureref.com/download.php to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 PureRef-1.11.1_x64.Appimage
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/PureRef-1.11.1_x64.Appimage
```

### Notify maintainers

@ElnuDev 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.9, NixOS, 23.11 (Tapir), 23.11.20230810.ce5e4a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250520
