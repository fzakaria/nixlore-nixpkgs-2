From: "Ashlynn Anderson" <github@pea.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/video/obs-studio/default.nix
Date: Thu, 28 Jan 2021 18:07:15 +0000
Message-ID: <111029.patch.97a7c0209b9f@nixpkgs.nixlore.dev>
In-Reply-To: <111029@nixpkgs.nixlore.dev>
References: <111029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111029/commits/97a7c0209b9f1b80fd892811b599c968ac4c0cf3
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/video/obs-studio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 61128eef1431..9fdb78c70382 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -45,7 +45,7 @@ in mkDerivation rec {
   src = fetchFromGitHub {
     owner = "obsproject";
     repo = "obs-studio";
-    rev = "refs/tags/${version}";
+    rev = version;
     sha256 = "1plr5a7k5scxlibhbknhhk19ipk8las14dzs7v64zx7rhpj00009";
     fetchSubmodules = true;
   };
