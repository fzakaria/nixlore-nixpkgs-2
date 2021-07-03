From: "Las Safin" <las@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gegl: Put aarch64-linux in badPlatforms
Date: Sat, 03 Jul 2021 11:26:06 +0000
Message-ID: <129119.patch.ed2cf554b255@nixpkgs.nixlore.dev>
In-Reply-To: <129119@nixpkgs.nixlore.dev>
References: <129119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129119/commits/ed2cf554b255a8d61b23b32b7586614b5edec92a
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #127347
---
 pkgs/development/libraries/gegl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
index bd67f3e6b7ca..f9b94f23dd8e 100644
--- a/pkgs/development/libraries/gegl/default.nix
+++ b/pkgs/development/libraries/gegl/default.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ jtojnar ];
     platforms = platforms.unix;
+    badPlatforms = [ "aarch64-linux" ];
   };
 }
