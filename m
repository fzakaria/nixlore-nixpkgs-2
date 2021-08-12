From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextpnr: 2021.07.28 -> 2021.08.06
Date: Thu, 12 Aug 2021 05:36:05 +0000
Message-ID: <133586.patch.892c6cfd95dc@nixpkgs.nixlore.dev>
In-Reply-To: <133586@nixpkgs.nixlore.dev>
References: <133586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133586/commits/892c6cfd95dcd8ede91fe24690a84458724893a8
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/compilers/nextpnr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
index c812a3bb8233..2516d9c8100b 100644
--- a/pkgs/development/compilers/nextpnr/default.nix
+++ b/pkgs/development/compilers/nextpnr/default.nix
@@ -14,14 +14,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "nextpnr";
-  version = "2021.07.28";
+  version = "2021.08.06";
 
   srcs = [
     (fetchFromGitHub {
       owner  = "YosysHQ";
       repo   = "nextpnr";
-      rev    = "39a7381928359934788aefd670c835dedbbf2cd7";
-      sha256 = "1rs95vp5m3fdvhmjilj2r2g54xlabd3vy8wii1ammajqkyamy8x3";
+      rev    = "dd6376433154e008045695f5420469670b0c3a88";
+      sha256 = "197k0a3cjnwinr4nnx7gqvpfi0wdhnmsmvcx12166jg7m1va5kw7";
       name   = "nextpnr";
     })
     (fetchFromGitHub {
