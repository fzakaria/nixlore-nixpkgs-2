From: =?utf-8?q?=E6=83=B3=E5=87=BA=E7=BD=91=E5=90=8D=E5=95=A6?= <a15315862177@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/lsp-plugins/default.nix
Date: Fri, 08 Jul 2022 06:46:34 +0000
Message-ID: <180649.patch.926efe7d6950@nixpkgs.nixlore.dev>
In-Reply-To: <180649@nixpkgs.nixlore.dev>
References: <180649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180649/commits/926efe7d6950b63e2ad604f09b13500aa2566afa
X-GitHub-Login: sb-child
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 pkgs/applications/audio/lsp-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
index afebb276770c..5aa456cc4392 100644
--- a/pkgs/applications/audio/lsp-plugins/default.nix
+++ b/pkgs/applications/audio/lsp-plugins/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/sadko4u/${pname}/releases/download/${version}/${pname}-src-${version}.tar.gz";
-    sha256 = "0g1q31wkxb9w792ip9qlh0gvq8gz80c3ssi2zd3pzmp6ikk7k8wi";
+    sha256 = "sha256-qIakDWNs8fQmlw/VHwTET2LmIvI+6I6zK88bmsWF4VI=";
   };
 
   nativeBuildInputs = [ pkg-config php makeWrapper ];
