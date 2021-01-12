From: "sjoerdvisscher" <sjoerdvisscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-format from clang overrides clang-format from clang-tools on macOS
Date: Tue, 12 Jan 2021 14:23:04 +0000
Message-ID: <109116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109116
X-GitHub-Login: sjoerdvisscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On macOS I don't get the right version of clang-format in a nix shell

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-shell --pure -p clang-tools which` on a macOS
2. `$ which clang-format`
3. The result is: `/nix/store/19gxjliz9sbhm2aqlghryk67n6r40z6f-clang-7.1.0/bin/clang-format`

**Expected behavior**
Expected result would be `/nix/store/fb52vzv8rhw2vfqaid12rswhiqwp3mr8-clang-tools-10.0.0/bin/clang-format`

**Additional context**
Does not happen on Linux

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(sjoerdvisscher): `"nixpkgs-20.09pre235494.225628ff02c"`
 - nixpkgs: `/Users/sjoerdvisscher/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109116
