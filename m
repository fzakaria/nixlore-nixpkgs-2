From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get pkgsCross.wasi32.buildPackages.haskell.compiler.{ghc961,ghcHEAD} to work
Date: Sun, 12 Mar 2023 14:05:14 +0000
Message-ID: <220835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220835
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some hints can be gathered from [ghc-wasm-meta](https://gitlab.haskell.org/ghc/ghc-wasm-meta). First prerequisite seems to be packaging `libffi-wasi`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220835
