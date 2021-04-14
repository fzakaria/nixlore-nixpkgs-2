From: "Lars Rasmusson" <Lars.Rasmusson@ri.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.ITree: changed pname to InteractionTrees
Date: Wed, 14 Apr 2021 12:27:51 +0000
Message-ID: <119418.patch.7e9616427bf8@nixpkgs.nixlore.dev>
In-Reply-To: <119418@nixpkgs.nixlore.dev>
References: <119418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119418/commits/7e9616427bf84d4439d47f39f8de6802dee0e51b
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ITree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/ITree/default.nix b/pkgs/development/coq-modules/ITree/default.nix
index 31fea99cb84e..95174d9547ed 100644
--- a/pkgs/development/coq-modules/ITree/default.nix
+++ b/pkgs/development/coq-modules/ITree/default.nix
@@ -1,7 +1,7 @@
 { lib, mkCoqDerivation, coq, version ? null , paco, coq-ext-lib }:
 
 with lib; mkCoqDerivation rec {
-  pname = "ITree";
+  pname = "InteractionTrees";
   owner = "DeepSpec";
   inherit version;
   defaultVersion = with versions; switch coq.coq-version [
