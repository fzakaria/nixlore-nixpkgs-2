From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-7: error: linker command failed with exit code 1
Date: Sun, 25 Oct 2020 11:40:22 +0000
Message-ID: <101642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101642
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Linker issues while trying to build some packages: `ld: file/library/framework not found`

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p <any package mentioned below>`

**Expected behavior**
A package should be successfully build

**Notify maintainers**
@zimbatm @ebzzry @copumpkin @vdemeester @atkinschang @Chili-Man @raskin @zaninime @ma27

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.1.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels(yevhenshymotiuk): `"darwin, home-manager, nixpkgs-21.03pre246624.cfed29bfcb2"`
 - nixpkgs: `/Users/yevhenshymotiuk/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- direnv
- minikube
- nixfmt
- octave
- ripgrep-all
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101642
