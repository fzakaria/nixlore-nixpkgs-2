From: "tr3foil" <tr3foil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for building sd-image with a FS other than Ext4
Date: Sat, 02 Sep 2023 01:09:39 +0000
Message-ID: <252868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252868
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This isn't really a bug, but I'm not sure what other label or template to use.

A bootable sd-image can be built using `nixpkgs/nixos/modules/installer/sd-card/sd-image-*.nix`. This builds an image using the Ext4 filesystem, a very sensible default.

I would like to build an image using the f2fs filesystem. I think wanting to use a different fs is probably a decently common usecase.


### Additional context
`sd-image.nix` calls `make-ext4-fs.nix`. Perhaps I could add a similar function for f2fs? Or even better, a generalized function to create a given fs.


### Notify maintainers

@mschwaig
@wucke13
@samueldr

### Metadata
`$ nix-info -m`:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.49, NixOS, 23.11 (Tapir), 23.11.20230828.3efb0f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
 
 *PS: this is my first issue, so please let me know if I should do anything differently in the future!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252868
