From: "Aroun" <login@b-vo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
Date: Mon, 08 May 2023 22:21:41 +0000
Message-ID: <230775.patch.ed83d08a7641@nixpkgs.nixlore.dev>
In-Reply-To: <230775@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775/commits/ed83d08a764100ffba2ac69c2bd4fea04fdc98ea
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../video/obs-studio/plugins/obs-backgroundremoval/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
index abcab8a4a97a..8bbef64e1e0b 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "occ-ai";
     repo = "obs-backgroundremoval";
-    rev = "${version}";
+    rev = version;
     hash = "sha256-QoC9/HkwOXMoFNvcOxQkGCLLAJmsja801LKCNT9O9T0=";
   };
 
