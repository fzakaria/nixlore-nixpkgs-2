From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-updates haskellPackages.lzma hydra build fail
Date: Sat, 10 Apr 2021 09:36:57 +0000
Message-ID: <118996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118996
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

As seen here: https://hydra.nixos.org/build/141178201/nixlog/1/tail
that package build fails with:

```
Setup: Missing dependency on a foreign library:
* Missing (or bad) header file: lzma.h
* Missing (or bad) C library: lzma
```

I noticed because it’s a dependency of cachix. /cc @domenkozar 

After a bit of searching I think the breaking change was this one: https://github.com/NixOS/nixpkgs/pull/116335 /cc @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118996
