From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidplayfp: 3.2.3 -> 3.3.0
Date: Mon, 14 Dec 2026 03:28:28 +0000
Message-ID: <602170.patch.c32c1dbf8024@nixpkgs.nixlore.dev>
In-Reply-To: <602170@nixpkgs.nixlore.dev>
References: <602170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602170/commits/c32c1dbf8024109ee8977ee9fdf165faf1a7e3e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sidplayfp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sidplayfp/package.nix b/pkgs/by-name/si/sidplayfp/package.nix
index ffeb4ea8eb84..0c0645d4ba6c 100644
--- a/pkgs/by-name/si/sidplayfp/package.nix
+++ b/pkgs/by-name/si/sidplayfp/package.nix
@@ -38,13 +38,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sidplayfp";
-  version = "3.2.3";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "sidplayfp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DYTg5Ycg/bVrpHDUwVIO4WKALXcuEcBSC6uBKI0r7H0=";
+    hash = "sha256-rPpw/GVwl7OqhTWp9y55gYF3BHJjfFZqRdUfQmBQuGQ=";
   };
 
   postPatch = ''
