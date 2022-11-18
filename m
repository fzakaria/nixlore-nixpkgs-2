From: "Valentino" <65391343+luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Done
Date: Fri, 18 Nov 2022 18:07:36 +0000
Message-ID: <201793.patch.f459b8c2ef74@nixpkgs.nixlore.dev>
In-Reply-To: <201793@nixpkgs.nixlore.dev>
References: <201793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201793/commits/f459b8c2ef74916061e3ed54dcd2cdfae609ccc4
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/swayhide.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/sway/swayhide.nix b/pkgs/applications/window-managers/sway/swayhide.nix
index d2983726bd68..335fef170437 100644
--- a/pkgs/applications/window-managers/sway/swayhide.nix
+++ b/pkgs/applications/window-managers/sway/swayhide.nix
@@ -7,12 +7,12 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "swayhide";
-  version = "v0.2.1";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "NomisIV";
     repo = pname;
-    rev = "${version}";
+    rev = "v${version}";
     sha256 = "sha256-ICDz3oDuXl/DAO4njoLJuv7hRXt76nGPPQlBVcc+hZo=";
   };
 
