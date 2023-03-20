From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltex-ls: 15.2.0 -> 16.0.0
Date: Mon, 20 Mar 2023 02:48:09 +0000
Message-ID: <222128.patch.924aef28c034@nixpkgs.nixlore.dev>
In-Reply-To: <222128@nixpkgs.nixlore.dev>
References: <222128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222128/commits/924aef28c03453a3a894dd6bd7f8d561b0500efa
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/valentjn/ltex-ls/releases/tag/16.0.0
---
 pkgs/tools/text/ltex-ls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/ltex-ls/default.nix b/pkgs/tools/text/ltex-ls/default.nix
index c2464895cf90..a494ebfe864f 100644
--- a/pkgs/tools/text/ltex-ls/default.nix
+++ b/pkgs/tools/text/ltex-ls/default.nix
@@ -2,11 +2,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "ltex-ls";
-  version = "15.2.0";
+  version = "16.0.0";
 
   src = fetchurl {
     url = "https://github.com/valentjn/ltex-ls/releases/download/${version}/ltex-ls-${version}.tar.gz";
-    sha256 = "sha256-ygjCFjYaP9Lc5BLuOHe5+lyaKpfDhicR783skkBgo7I=";
+    sha256 = "sha256-lW1TfTckqhCmhjcvduISY9qAdKPM/0cobxbIrCq5JkQ=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
