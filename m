From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Tue, 01 Mar 2022 14:36:24 +0000
Message-ID: <162374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixing common build failures in pkgsStatic.haskellPackages

See the commit messages for details.

###### Things done

- built static GHCs 9.0.2 and 9.2.1
- built `pkgsStatic.haskellPackages.{QuickCheck,pretty-simple}` (previously failing)
- built and tested `pkgsStatic.haskellPackages.pandoc`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162374
base-commit: 8a27cdef32eed3ca53275be718ba3565323e2987
