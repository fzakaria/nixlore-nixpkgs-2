From: "zzywysm" <zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: isoalloc
Date: Fri, 06 Jan 2023 19:29:52 +0000
Message-ID: <209361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209361
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
isoalloc is another heap memory allocator, specifically focused on security.

It appears that to add support for isoalloc, a package for it will need to be created in `pkgs/development/libraries`, and then a corresponding entry created in `nixos/modules/config/malloc.nix`.

`**Metadata**

* homepage URL: https://github.com/struct/isoalloc/
* source URL: https://github.com/struct/isoalloc/
* license: Apache 2.0
* platforms: Linux, Darwin
* documentation reference: https://struct.github.io/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209361
