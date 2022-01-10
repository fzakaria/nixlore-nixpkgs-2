From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Vala updates 2022-01-09
Date: Mon, 10 Jan 2022 04:28:25 +0000
Message-ID: <154239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154239
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Two releases in a day.
~~Drafting this until I am no longer tired... :crying_cat_face:  (https://github.com/NixOS/nixpkgs/pull/154086#issuecomment-1008531158)~~ Just have some sleep...

Seems that I have read this yesterday...

> Various improvements and bug fixes:
>
>   - codegen:
>     + Correctly handle chain up of struct creation methods [#1264 <https://gitlab.gnome.org/GNOME/vala/issues/1264>]
>     + Use a dedicated EmitContext for _variant_get*() functions
>     + (0.52.10) gtkmodule: Handle nested closure elements and bind them accordingly [#1262 <https://gitlab.gnome.org/GNOME/vala/issues/1262>]
>   - vala:
>     + NullLiteral is not a valid argument for string concatenation [#1260 <https://gitlab.gnome.org/GNOME/vala/issues/1260>]
>     + Set is_yield_expression in async context when chaining up to async base ctor
>     + Report statement parsing error if it is not meant to be an expression [#1261 <https://gitlab.gnome.org/GNOME/vala/issues/1261>]
>     + girparser: Avoid possibily creating duplicated attributes
>   - vapigen.m4: use $PKG_CONFIG_SYSROOT_DIR
>
> Bindings:
>
>   - glib-2.0: Always use the actual C type for CCode.array_length_type
>   - gstreamer: Cherry-pick bindings fixes from 0.56

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154239
base-commit: af991701576bcfe83b8875b54127a9b726a5dede
