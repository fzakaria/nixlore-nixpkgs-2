From: "feijoas" <feijoas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ulauncher: command line arguments are ignored
Date: Fri, 27 Aug 2021 16:40:43 +0000
Message-ID: <135936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135936
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ulauncher does seem to ignore command line arguments.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install ulauncher globally
2. run ulauncher --hide-window  or ulauncher -h

### Expected behavior
ulauncher starts without a window/prints the help tests.

### Notify maintainers
@aaronjanse 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.05.2549.a1007637cea"`
 - channels(mschneider): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135936
