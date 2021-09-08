From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox: Missing VBoxREM.so
Date: Wed, 08 Sep 2021 13:53:46 +0000
Message-ID: <137104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137104
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When starting a VM I get the following error:
```console
Oracle VM VirtualBox Headless Interface 6.1.26
(C) 2008-2021 Oracle Corporation
All rights reserved.

VBoxHeadless: supR3HardenedVerifyFileFollowSymlinks: Failed to resolve the real path '/nix/store/c6kdfp69cr9830m4kx690rrw1bssj52f-virtualbox-6.1.26/libexec/virtualbox/components/VBoxREM.so': No such file or directory (2)
```
### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"home-manager, nixos-21.11pre313120.23d5823337f"`
 - channels(otavio): `"nixos-21.05.2981.1e5c35dfbc8, nixpkgs-21.11pre312229.08ef0f28e3a"`
 - nixpkgs: `/home/otavio/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137104
