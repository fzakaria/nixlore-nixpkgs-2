From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] haskellPackages.universe-dependent-sum: Remove broken flag
Date: Fri, 15 Jan 2021 20:20:09 +0000
Message-ID: <109474.patch.71e660bb8d57@nixpkgs.nixlore.dev>
In-Reply-To: <109474@nixpkgs.nixlore.dev>
References: <109474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109474/commits/71e660bb8d57e7586dce1df2c02e46b64a9c3b11
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-hackage2nix.yaml | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index d03961966736..c74a4c8c9723 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -11013,13 +11013,10 @@ broken-packages:
   - unitym-yesod
   - universal-binary
   - universe
-  - universe-base
-  - universe-dependent-sum
   - universe-instances-base
   - universe-instances-extended
   - universe-instances-trans
   - universe-reverse-instances
-  - universe-some
   - universe-th
   - unix-fcntl
   - unix-handle
