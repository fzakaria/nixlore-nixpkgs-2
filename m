From: "Xaver Hellauer" <xaver.hellauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/applications/misc/clipmenu/default.nix
Date: Tue, 28 Jul 2020 15:06:29 +0000
Message-ID: <94085.patch.f8e65461ebd4@nixpkgs.nixlore.dev>
In-Reply-To: <94085@nixpkgs.nixlore.dev>
References: <94085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94085/commits/f8e65461ebd419c953f708a04b03167ed3a3e30d
X-GitHub-Login: xaverh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@gmail.com>
---
 pkgs/applications/misc/clipmenu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/clipmenu/default.nix b/pkgs/applications/misc/clipmenu/default.nix
index c143f7044500..409865692c68 100644
--- a/pkgs/applications/misc/clipmenu/default.nix
+++ b/pkgs/applications/misc/clipmenu/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "0ddj5xcwrdb2qvrndvhv8j6swcqc8dvv5i00pqk35rfk5mrl4hwv";
   };
 
-  preBuild = ''
+  postPatch = ''
     substituteInPlace ./Makefile --replace /usr "$out"
   '';
 
