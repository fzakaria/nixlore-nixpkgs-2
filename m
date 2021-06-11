From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A headless librsvg so servers/clis don't depend on NixOS environment.noXlibs
Date: Fri, 11 Jun 2021 16:21:46 +0000
Message-ID: <126611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126611
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Provide a headless variation of `librsvg`, to decrease the build closure size of `pythonPackages.sphinx` and `ghc`, making the `ghc` package invariant under changing `environment.noXlibs`.

**Metadata**

* homepage URL: same
* source URL: same
* license: same
* platforms: more?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126611
