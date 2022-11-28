From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update bibata-cursors to 2.0.2
Date: Mon, 28 Nov 2022 04:07:57 +0000
Message-ID: <203394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203394
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name

- `nix search` name: `bibata-cursors`
- current version: [1.1.2](https://github.com/ful1e5/Bibata_Cursor/tree/v1.1.2)
- desired version: [2.0.2](https://github.com/ful1e5/Bibata_Cursor/tree/v2.0.2)

###### Notify maintainers

maintainers: @rawkode @AdsonCicilioti

###### Note for maintainers

Please tag this issue in your PR.

The `Makefile` is likely gone, and to generate cursors from scratch we probably also need to bump [`clickgen`](https://github.com/ful1e5/clickgen) (note that [2.0.0](https://github.com/ful1e5/clickgen/releases/tag/v2.0.0) probably has breaking changes). Not sure if you wish to do that, or simply use the [release tarballs](https://github.com/ful1e5/Bibata_Cursor/releases/download/v2.0.2/Bibata.tar.gz).

AUR PKGBUILD:

- https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=bibata-cursor-theme
- https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=bibata-cursor-theme-bin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203394
