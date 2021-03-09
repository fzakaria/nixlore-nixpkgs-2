From: "Fabian Affolter" <fabian.affolter@fedoraproject.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uptimed: specify license
Date: Tue, 09 Mar 2021 23:27:51 +0000
Message-ID: <115648.patch.88ed7547931b@nixpkgs.nixlore.dev>
In-Reply-To: <115648@nixpkgs.nixlore.dev>
References: <115648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115648/commits/88ed7547931b579b6d9d9b33af3a28c581d4621e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/uptimed/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/uptimed/default.nix b/pkgs/tools/system/uptimed/default.nix
index 03f77eecfc38..170e0a0c28d6 100644
--- a/pkgs/tools/system/uptimed/default.nix
+++ b/pkgs/tools/system/uptimed/default.nix
@@ -23,7 +23,8 @@ stdenv.mkDerivation rec {
       which can also easily be used to show your records on a web page.
     '';
     homepage = "https://github.com/rpodgorny/uptimed/";
-    license = licenses.gpl2;
+    license = with licenses; [ gpl2Only lgpl21Plus ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 
