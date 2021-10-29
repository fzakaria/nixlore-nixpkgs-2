From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replay-sorcery: 0.5.0 -> 0.6.0
Date: Fri, 29 Oct 2021 01:22:47 +0000
Message-ID: <143518.patch.723e4910b1e1@nixpkgs.nixlore.dev>
In-Reply-To: <143518@nixpkgs.nixlore.dev>
References: <143518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143518/commits/723e4910b1e18e53ca84ac2aa72bf0021becf89f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/replay-sorcery/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/video/replay-sorcery/default.nix b/pkgs/tools/video/replay-sorcery/default.nix
index 8f362c3beb96..aa04853a0b7f 100644
--- a/pkgs/tools/video/replay-sorcery/default.nix
+++ b/pkgs/tools/video/replay-sorcery/default.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation rec {
   pname = "replay-sorcery";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "matanui159";
     repo = "ReplaySorcery";
     rev = version;
     fetchSubmodules = true;
-    sha256 = "sha256-HPkSOwfwcg4jLUzKfqdXgLu7mgD5H4wb9d2BrqWQeHc=";
+    sha256 = "sha256-MxsEoWA+NArkaOeMg2birOWxzrZaNNoxoSoNHRGT094=";
   };
 
   patches = [
