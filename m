From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: unstable-2023-06-23 -> unstable-2023-06-29
Date: Fri, 30 Jun 2023 01:20:26 +0000
Message-ID: <240624.patch.cdc2ae13c397@nixpkgs.nixlore.dev>
In-Reply-To: <240624@nixpkgs.nixlore.dev>
References: <240624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240624/commits/cdc2ae13c3977000627ba57419067ffff1c67f87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index fed8b1e9da84..26c66a0b2172 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "unstable-2023-06-23";
+  version = "unstable-2023-06-29";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "b9247810b90938339e87056a5d0f8a7f207d4ea4";
-    sha256 = "sha256-FJoSQSmlrceG9NVoEx1PvcS3IX/8Eu+Q2tzgx8DJjjc=";
+    rev = "a96608add40e316f25f15d9c9d1c1fbd86dbbebe";
+    sha256 = "sha256-bGJSeWq2TN7ukStu+oiYboGnm/RHbO6N0NdZC81IQ8k=";
   };
 
   sourceRoot = "source/klippy";
