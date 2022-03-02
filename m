From: "Caleb Maclennan" <caleb@alerque.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_sile:_0.12.2_=E2=86=92_0.12.3?=
Date: Wed, 02 Mar 2022 17:32:29 +0000
Message-ID: <162514.patch.ab704e8a27fc@nixpkgs.nixlore.dev>
In-Reply-To: <162514@nixpkgs.nixlore.dev>
References: <162514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162514/commits/ab704e8a27fcf59dc9b5e9cc9962000c678235a2
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/sile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
index 958ba9f88d8d..97407405a170 100644
--- a/pkgs/tools/typesetting/sile/default.nix
+++ b/pkgs/tools/typesetting/sile/default.nix
@@ -38,11 +38,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sile";
-  version = "0.12.2";
+  version = "0.12.3";
 
   src = fetchurl {
     url = "https://github.com/sile-typesetter/sile/releases/download/v${version}/${pname}-${version}.tar.xz";
-    sha256 = "0ilnb4gmrj5h5i4q7pl2pyd6n2rdc358x7r163ap0dszypq6f0si";
+    sha256 = "02ir4d08mixs79nrr0pwis59jhra9rldfcpbq45icrh8913i8b4j";
   };
 
   configureFlags = [
