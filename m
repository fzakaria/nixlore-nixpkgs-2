From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] postgresql: remove local name change
Date: Tue, 10 Nov 2020 09:40:04 +0000
Message-ID: <103287.patch.b433c7950584@nixpkgs.nixlore.dev>
In-Reply-To: <103287@nixpkgs.nixlore.dev>
References: <103287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103287/commits/b433c7950584ebac09b28368d622c329abce6de8
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13d6f9dceb4a..b9254fadb87c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17215,7 +17215,7 @@ in
     postgresql_9_5
     postgresql_9_6
     postgresql_10
-    postgresql_11_local
+    postgresql_11
     postgresql_12
     postgresql_13
   ;
