From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.compiler.ghcHEAD: get JS backend to work
Date: Tue, 03 Jan 2023 14:15:25 +0000
Message-ID: <208879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208879
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghcHEAD`  (and the to be released GHC 9.6) have a JS backend that will replace `ghcjs`. We should get it to work in order to be able to get rid of the burdensome `ghcjs` 8.10.7. Ideally we can do this via the already existing `pkgsCross.ghcjs` infrastructure, but emscripten is proving to be a little annoying, so it may not be entirely possible.

Upstream [build instructions](https://gitlab.haskell.org/ghc/ghc/-/wikis/javascript-backend).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208879
