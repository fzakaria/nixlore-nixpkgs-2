From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] luajit_2_0: 2.0.5-2020-12-28 -> 2.0.5-2021-05-17, luajit_2_1: 2.1.0-2020-12-28 -> 2.1.0-2021-05-22
Date: Sun, 23 May 2021 08:32:42 +0000
Message-ID: <124110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124110
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

*luajit_2_0*
Documentation updates.

https://github.com/LuaJIT/LuaJIT/compare/56c04accf975bff2519c34721dccbbdb7b8e6963...44684fa71d8af6fa8b3051c7d763bbfdcf7915d7

*luajit_2_1*
Various bugfixes, it also includes new `string.buffer` module https://htmlpreview.github.io/?https://github.com/LuaJIT/LuaJIT/blob/v2.1/doc/ext_buffer.html - "pickle" for luajit.

https://github.com/LuaJIT/LuaJIT/compare/65378759f38bb946e40f31799992434effd01bba...5783ba1bf73c53ca56e64ed0c462c62224f0393c

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124110
base-commit: 1f5baa4bf866b7443a1d0e3df7ed0dcf52ad64ca
