From: "Arseniy Chekanov" <senya@chekanov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.tart: unmark as broken
Date: Sat, 21 Nov 2020 23:52:22 +0000
Message-ID: <104541.patch.91781abf2de3@nixpkgs.nixlore.dev>
In-Reply-To: <104541@nixpkgs.nixlore.dev>
References: <104541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104541/commits/91781abf2de38ed8c6e84740825fdafab428161d
X-GitHub-Login: SenchoPens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 9a703781d80f..a8b43eed8d49 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -10412,7 +10412,6 @@ broken-packages:
   - Tape
   - tapioca
   - target
-  - tart
   - task
   - task-distribution
   - taskell
