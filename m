From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mongodb-tools: add bryanasdev000 as maintainer
Date: Mon, 15 Nov 2021 22:01:39 +0000
Message-ID: <146187.patch.519f1c78ace5@nixpkgs.nixlore.dev>
In-Reply-To: <146187@nixpkgs.nixlore.dev>
References: <146187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146187/commits/519f1c78ace5156288eb09a35acd3da8cbbb31d0
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mongodb-tools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/mongodb-tools/default.nix b/pkgs/tools/misc/mongodb-tools/default.nix
index 99809f779f25..a4dc2ba905c1 100644
--- a/pkgs/tools/misc/mongodb-tools/default.nix
+++ b/pkgs/tools/misc/mongodb-tools/default.nix
@@ -52,6 +52,7 @@ in buildGoPackage {
   meta = {
     homepage = "https://github.com/mongodb/mongo-tools";
     description = "Tools for the MongoDB";
+    maintainers = with lib.maintainers; [ bryanasdev000 ];
     license = lib.licenses.asl20;
   };
 }
