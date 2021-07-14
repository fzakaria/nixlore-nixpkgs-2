From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5base: apple silicon: fails to build
Date: Wed, 14 Jul 2021 21:54:46 +0000
Message-ID: <130240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130240
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Bulding `qt5.qtbase` fails on apple silicon.  [See the hydra log](https://nix-cache.s3.amazonaws.com/log/jcbh3gkvm043q9xjvdz6rj57nwz53mrr-qtbase-5.12.10.drv). It looks as though the `x86_64` linker is being invoked, see the bottom of the log.  Specifically `clang` is being passed `-triple x86_64-apple-macosx11.0.0`.

**To Reproduce**
Steps to reproduce the behavior:
Build `qt5.qtbase` on apple silicon.

**Expected behavior**
it builds.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: qt5.qtbase
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130240
