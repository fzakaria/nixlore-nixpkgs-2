From: "viniciusmuller" <viniciusmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `boot.loader.grub.systemEntryFlags`
Date: Thu, 02 Dec 2021 21:11:15 +0000
Message-ID: <148334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148334
X-GitHub-Login: viniciusmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I can't see a way to customize the entry flags of the generated grub configuration. This can be useful for things such as setting a class to the NixOS system (useful for theming) and others. I think something such as `boot.loader.grub.systemEntryFlags` could be added which is interpolated inside the entry flags of the NixOS system.


### Steps to reproduce
Try to add a class to the generated NixOS entry inside grub config.

Related issue: https://github.com/NixOS/nixpkgs/pull/122481

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148334
