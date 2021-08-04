From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvmPackages_13: init at 13.0.0-rc1
Date: Wed, 04 Aug 2021 09:49:39 +0000
Message-ID: <132643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132643
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Required for Chromium M94 (`chromiumDev`).
TODOs after this PR:
- [x] Forward port these changes to `llvmPackages_git`
- [x] Check which `llvmPackages_12` fixes weren't applied to `llvmPackages_git` and ping contributors
  - [R] 8dac270302a61b8d46aef2c8ff99fb59793db99f Revert "llvm_12: disable failing 'DebugInfo/X86/vla-multi.ll' on armv7l"
  - [M] 382fdc7ad3184c7d47f54feb535a970fe64a0f35 Merge master into staging-next
  - [x] a7c4537a729929f6670349f67d248ffb6ff800da pkgsi686Linux.llvmPackages_12.compiler-rt: fix build
  - [U] 9a761a4fc8f0b07c6162e334b34c69ddd9c754e8 llvmPackages_12: 12.0.0 -> 12.0.1
  - [n.a.] f69522b22745fcb808835a1f4c25d533bc46943d clang-tools: fix missing extra tools
  - [R] 68bc5b42240c796849212757008b1320acd04670 llvm_12: disable failing 'DebugInfo/X86/vla-multi.ll' on armv7l
  - [M] dcfc50245878e2eedca9cda9c8cee6c6dcd81a1b Merge master into staging-next
  - [x] cc7740ae770c52ac1f385aa25cfc143fe79c6b6e lldb: python into lib & wrap binary
  - [x] e097f7efc77726a17acca7be3e6e2346331883f3 lldb: fix python lldb library
  - [M] 6076dbb0855cf11aff185dbbfca477be1546ae89 Merge master into staging-next
  - [x] cf4e1b9e62ab987552eb676f7618ea085f12a751 llvmPackages_12.compiler-rt: fix build on darwin
  - [x] 3530837417da13076a2c8412de2c0c385dfbd648 llvmPackages*.clang: fix linker invocation with LLVMgold plugin
- [ ] Ask John Ericson regarding the GNU install dirs patches

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132643
base-commit: f6ccdfcd2ac4f2e259d20e378737dcbd0ca7debe
