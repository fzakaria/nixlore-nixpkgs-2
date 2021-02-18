From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.loader.grub.forcei686 fails when used in a flake
Date: Thu, 18 Feb 2021 11:29:25 +0000
Message-ID: <113581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113581
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just installed nixos on an old intel mac with 32 bit uefi, so I have grub `forcei686` set.

However, when I use the experimental flake.nix support `nixos-rebuild switch` this fails with:
```
error: --- ThrownError ------------------------------------------------------------------------ nix
i686 Linux package set can only be used with the x86 family.
...
trace: while evaluating the attribute 'installBootLoader'
```


**To Reproduce**
Machine config here:
https://github.com/edrex/nixos-config/blob/master/machines/silversurfer/configuration.nix

**Expected behavior**
option works the same as without /etc/nixos/flake.nix

@matthewbauer @FlorianFranzen @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113581
