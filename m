From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.mkDerivation: run dos2unix on revised cabal files
Date: Mon, 19 Dec 2022 11:11:38 +0000
Message-ID: <206840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206840
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we'll detect if a cabal file uses DOS file endings before applying cabal revisions. If not, we should run dos2unix after applying a revision to prevent patches failing to apply later.

https://github.com/haskell/hackage-server/issues/316
https://github.com/commercialhaskell/all-cabal-files/issues/11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206840
