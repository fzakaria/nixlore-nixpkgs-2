From: "April John" <waterdev@galaxycrow.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: 29.0.2 -> 29.1.3
Date: Sun, 16 Jul 2023 18:48:36 +0000
Message-ID: <243840.patch.ef4132c3f980@nixpkgs.nixlore.dev>
In-Reply-To: <243840@nixpkgs.nixlore.dev>
References: <243840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243840/commits/ef4132c3f980c05a4d2f70844a936f3e6b73dabb
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 2ac85084b413..493fad0adbf9 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -50,7 +50,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "obs-studio";
-  version = "29.0.2";
+  version = "29.1.3";
 
   src = fetchFromGitHub {
     owner = "obsproject";
