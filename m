From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xxHash: Allow building on all platforms
Date: Tue, 08 Mar 2022 08:09:52 +0000
Message-ID: <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
In-Reply-To: <163279@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279/commits/1cd975de311de494a67cac6047a1eb7878e3a964
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xxHash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
index acaba0e5542f..336dd5b32576 100644
--- a/pkgs/development/libraries/xxHash/default.nix
+++ b/pkgs/development/libraries/xxHash/default.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Cyan4973/xxHash";
     license = with licenses; [ bsd2 gpl2 ];
     maintainers = with maintainers; [ orivej ];
-    platforms = platforms.unix;
+    platforms = platforms.all;
   };
 }
