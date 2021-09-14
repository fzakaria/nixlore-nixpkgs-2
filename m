From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim 0.5.0 fails to build
Date: Tue, 14 Sep 2021 14:04:03 +0000
Message-ID: <137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137829
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Neovim 0.5.0 fails to build due to incorrect permissions.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `neovim` from `unstable`

### Additional context

```
substituteStream(): WARNING: pattern 'Name=Neovim' doesn't match anything in file '/nix/store/0a1ybbq252b46dzi5g644rfmmkbbblz8-neovim-0.5.0/share/applications/nvim.desktop'
/nix/store/7xdjqpzv0w4pkz8z2hbv8sj98zhy6g7n-hook/nix-support/setup-hook: line 40: /nix/store/s50aclcycg186nigchin5mnlsdfr3lzl-neovim-0.5.0/bin/nvim-python3: Permission denied
```

### Notify maintainers
@Ma27 @manveru @rvolosatovs 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.05.20210906.fd6dba4 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.11pre309670.253aecf69ed, home-manager"`
 - channels(giulio): `""`
 - nixpkgs: `/nix/store/gk0xwmhhxb48i2kxlyrsm0vrczjjf6ja-source`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137829
