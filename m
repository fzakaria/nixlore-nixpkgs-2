From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddclient: update maintainers
Date: Thu, 20 Jul 2023 02:49:05 +0000
Message-ID: <244437.patch.c1c0e5be7617@nixpkgs.nixlore.dev>
In-Reply-To: <244437@nixpkgs.nixlore.dev>
References: <244437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244437/commits/c1c0e5be7617926bbab811f7ee6140922932161f
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ddclient/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
index b39af1930100..95d16f79a3b7 100644
--- a/pkgs/tools/networking/ddclient/default.nix
+++ b/pkgs/tools/networking/ddclient/default.nix
@@ -40,6 +40,6 @@ perlPackages.buildPerlPackage rec {
     homepage = "https://ddclient.net/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ SuperSandro2000 ];
+    maintainers = with maintainers; [ majiir ];
   };
 }
