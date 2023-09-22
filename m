From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] spark: 3.4.1->3.4.2
Date: Fri, 22 Sep 2023 17:52:44 +0000
Message-ID: <256737.patch.7697f2ef7f17@nixpkgs.nixlore.dev>
In-Reply-To: <256737@nixpkgs.nixlore.dev>
References: <256737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256737/commits/7697f2ef7f17a22747e1b9e4dc16120a173ed483
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/spark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
index 3d6c620cb938..19c4b280a60c 100644
--- a/pkgs/applications/networking/cluster/spark/default.nix
+++ b/pkgs/applications/networking/cluster/spark/default.nix
@@ -70,8 +70,8 @@ in
   };
   spark_3_4 = spark rec {
     pname = "spark";
-    version = "3.4.1";
-    hash = "sha256-4vC9oBCycVNy3hIxFII65j7FHlrxhDURU3NmsJZPDDU=";
+    version = "3.4.2";
+    hash = "sha256-qr0tRuzzEcarJznrQYkaQzGqI7tugp/XJpoZxL7tJwk=";
   };
   spark_3_3 = spark rec {
     pname = "spark";
