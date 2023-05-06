From: "Jacob Alexander Tice" <jacob.a.tice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] vkquake 1.20.3 -> 1.30.1
Date: Sat, 06 May 2023 14:22:34 +0000
Message-ID: <230345.patch.2f5d3b047cca@nixpkgs.nixlore.dev>
In-Reply-To: <230345@nixpkgs.nixlore.dev>
References: <230345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230345/commits/2f5d3b047cca7062eb9fdaf68fe1b6ca32648424
X-GitHub-Login: daemonspudguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/vulkan.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 8b63b546cf69..9340759652aa 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -4,7 +4,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vkquake";
-  version = "1.22.3";
+  version = "1.30.1";
 
   src = fetchFromGitHub {
     owner = "Novum";
@@ -56,6 +56,6 @@ stdenv.mkDerivation rec {
     '';
 
     platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [ ylh ];
+    maintainers = with maintainers; [ ylh daemonspudguy ];
   };
 }
