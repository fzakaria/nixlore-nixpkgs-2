From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nheko fails to build on master / latest channells
Date: Sat, 08 Aug 2020 14:52:44 +0000
Message-ID: <94942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94942
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The build fails, see https://hydra.nixos.org/build/124911367/nixlog/1/tail

I haven't succeeded in bisecting this, using `stdenv = clangStdenv` "fixes" the issue with warnings such as:

```
  clang-7: warning: argument unused during compilation: '-Xarch_x86_64 -include/build/source/build/CMakeFiles/nheko.dir/cmake_pch_x86_64.hxx'
   [-Wunused-command-line-argument]
```

Instead of the errors, but I'm perplexed as to what could be the source of this issue.

cc @ekleog @fpletz

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nheko
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94942
