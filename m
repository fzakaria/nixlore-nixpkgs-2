From: =?utf-8?q?=E3=82=AE=E3=83=A3=E3=83=A9?= <me@gyara.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: 0.9.19 -> 0.9.20
Date: Wed, 19 Jul 2023 12:55:59 +0000
Message-ID: <244343.patch.f438d650b48d@nixpkgs.nixlore.dev>
In-Reply-To: <244343@nixpkgs.nixlore.dev>
References: <244343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244343/commits/f438d650b48d7e92c762debc9c005ae325c33131
X-GitHub-Login: laxect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waybar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index 24c123325a17..3e082bf0811e 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -48,13 +48,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "waybar";
-  version = "0.9.19";
+  version = "0.9.20";
 
   src = fetchFromGitHub {
     owner = "Alexays";
     repo = "Waybar";
     rev = version;
-    hash = "sha256-55ZPqq/tJmF4sNdK72cgjXUWR4YtUfOrpePHn+E9T74=";
+    hash = "sha256-xLcoysnCPB9+jI5cZokWWIvXM5wo3eXOe/hXfuChBR4=";
   };
 
   postUnpack = lib.optional cavaSupport ''
