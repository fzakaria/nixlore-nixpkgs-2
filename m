From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove maintainers
Date: Fri, 19 Mar 2021 08:10:04 +0000
Message-ID: <116822.patch.91913d3660b9@nixpkgs.nixlore.dev>
In-Reply-To: <116822@nixpkgs.nixlore.dev>
References: <116822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116822/commits/91913d3660b969ce700f17ad6f1094164491c264
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polar-bookshelf/1.100.14.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/polar-bookshelf/1.100.14.nix b/pkgs/applications/misc/polar-bookshelf/1.100.14.nix
index 6d421a2dbc4a..7f919bf26f16 100644
--- a/pkgs/applications/misc/polar-bookshelf/1.100.14.nix
+++ b/pkgs/applications/misc/polar-bookshelf/1.100.14.nix
@@ -85,6 +85,6 @@ stdenv.mkDerivation rec {
     description = "Personal knowledge repository for PDF and web content supporting incremental reading and document annotation";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = [ maintainers.noneucat ];
+    maintainers = [ ];
   };
 }
