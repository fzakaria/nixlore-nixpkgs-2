From: "Aiken Cairncross" <acairncross@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vhd2vl: Fix executable name
Date: Mon, 13 Jun 2022 09:17:31 +0000
Message-ID: <177493.patch.578044e9245e@nixpkgs.nixlore.dev>
In-Reply-To: <177493@nixpkgs.nixlore.dev>
References: <177493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177493/commits/578044e9245e1b33a7c8eedda99848473ceaa7cf
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/vhd2vl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/vhd2vl/default.nix b/pkgs/applications/science/electronics/vhd2vl/default.nix
index 089ebb9bb198..d22a313f0969 100644
--- a/pkgs/applications/science/electronics/vhd2vl/default.nix
+++ b/pkgs/applications/science/electronics/vhd2vl/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    install -D -m755 src/vhd2vl $out/bin/vdh2vl
+    install -D -m755 src/vhd2vl $out/bin/vhd2vl
     runHook postInstall
   '';
 
