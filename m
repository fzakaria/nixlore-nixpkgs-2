From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] osinfo-db-tools: mark supported on darwin
Date: Mon, 27 Dec 2021 15:49:22 +0000
Message-ID: <152348.patch.d2a97c8ff3b4@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348/commits/d2a97c8ff3b43c9a3f13b68dee8b7b0cdbbee428
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/osinfo-db-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/osinfo-db-tools/default.nix b/pkgs/tools/misc/osinfo-db-tools/default.nix
index 189f549e172f..cf0ab2776ba5 100644
--- a/pkgs/tools/misc/osinfo-db-tools/default.nix
+++ b/pkgs/tools/misc/osinfo-db-tools/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     homepage = "https://libosinfo.org/";
     changelog = "https://gitlab.com/libosinfo/osinfo-db-tools/-/blob/v${version}/NEWS";
     license = licenses.lgpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
   };
 }
