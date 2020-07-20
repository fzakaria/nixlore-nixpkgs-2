From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-compiling argyllcms for aarch64 fails
Date: Mon, 20 Jul 2020 05:41:13 +0000
Message-ID: <93507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93507
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`argyllcms` fails to build when attempting to cross-compile to aarch64 on `nixpkgs`:
```
...
aarch64-unknown-linux-gnu-gcc: error: unrecognized command line option '-m64'
aarch64-unknown-linux-gnu-gcc: error: unrecognized command line option '-m64'
aarch64-unknown-linux-gnu-gcc: error: unrecognized command line option '-m64'
...
```
**To Reproduce**
`nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.argyllcms`

**Expected behavior**
`pkgsCross.aarch64-multiplatform.argyllcms` builds without error.

**Metadata**
- nixpkgs `c71518e75bf`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgsCross.aarch64-multiplatform.argyllcms 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93507
