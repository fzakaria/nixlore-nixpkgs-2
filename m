From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Port patch fixing cabal Paths_* module caused reference cycle on aarch64-darwin to GHC 9.4
Date: Sat, 11 Mar 2023 11:27:52 +0000
Message-ID: <220647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220647
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem described in #140774 also affects GHC 9.4 (and will also affect GHC 9.6 etc.), so we need to rebase the relevant `Cabal-3.6-paths-fix-cycle-aarch64-darwin.patch` for Cabal 3.8 (and 3.10). The issue is not pressing, but should be taken care of before we switch to GHC 9.4 as the default compiler.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220647
