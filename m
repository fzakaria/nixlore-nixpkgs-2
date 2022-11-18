From: "Valentino" <65391343+luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fixed some errors
Date: Fri, 18 Nov 2022 18:07:35 +0000
Message-ID: <201793.patch.d838114cdf13@nixpkgs.nixlore.dev>
In-Reply-To: <201793@nixpkgs.nixlore.dev>
References: <201793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201793/commits/d838114cdf13c4d8238f434b769407a7822e4a11
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/swayhide.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/sway/swayhide.nix b/pkgs/applications/window-managers/sway/swayhide.nix
index e83a631406b3..d2983726bd68 100644
--- a/pkgs/applications/window-managers/sway/swayhide.nix
+++ b/pkgs/applications/window-managers/sway/swayhide.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "NomisIV";
     repo = pname;
-    rev = "v${version}";
+    rev = "${version}";
     sha256 = "sha256-ICDz3oDuXl/DAO4njoLJuv7hRXt76nGPPQlBVcc+hZo=";
   };
 
