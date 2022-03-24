From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fnc: Fix indentation
Date: Thu, 24 Mar 2022 18:22:14 +0000
Message-ID: <165667.patch.0dc943d95d98@nixpkgs.nixlore.dev>
In-Reply-To: <165667@nixpkgs.nixlore.dev>
References: <165667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165667/commits/0dc943d95d98b57cbf092a6d46ecaf63724a4773
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/fnc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/fnc/default.nix b/pkgs/applications/version-management/fnc/default.nix
index b731be14510c..1393ba51ab86 100644
--- a/pkgs/applications/version-management/fnc/default.nix
+++ b/pkgs/applications/version-management/fnc/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ zlib ncurses ] ++
-	(lib.optional stdenv.isDarwin libiconv);
+    (lib.optional stdenv.isDarwin libiconv);
 
   makeFlags = [ "PREFIX=$(out)" ];
 
