From: =?utf-8?q?=E6=83=B3=E5=87=BA=E7=BD=91=E5=90=8D=E5=95=A6?= <55868015+sb-child@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lsp-plugins: 1.2.1 -> 1.2.2
Date: Fri, 08 Jul 2022 06:46:33 +0000
Message-ID: <180649.patch.78790bfedebf@nixpkgs.nixlore.dev>
In-Reply-To: <180649@nixpkgs.nixlore.dev>
References: <180649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180649/commits/78790bfedebf75aa95ae2ebe5d33644f1a8e9379
X-GitHub-Login: sb-child
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/lsp-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
index 5fc0a94d7576..afebb276770c 100644
--- a/pkgs/applications/audio/lsp-plugins/default.nix
+++ b/pkgs/applications/audio/lsp-plugins/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "lsp-plugins";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchurl {
     url = "https://github.com/sadko4u/${pname}/releases/download/${version}/${pname}-src-${version}.tar.gz";
-    sha256 = "sha256-wHibZJbrgy7t0z2rRDe1FUAG38BW/dR0JgoKVWYCn60=";
+    sha256 = "0g1q31wkxb9w792ip9qlh0gvq8gz80c3ssi2zd3pzmp6ikk7k8wi";
   };
 
   nativeBuildInputs = [ pkg-config php makeWrapper ];
