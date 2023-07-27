From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tensorstore: specify meta.sourceProvenance
Date: Thu, 27 Jul 2023 21:18:55 +0000
Message-ID: <245792.patch.ef573449913f@nixpkgs.nixlore.dev>
In-Reply-To: <245792@nixpkgs.nixlore.dev>
References: <245792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245792/commits/ef573449913f7c3c883945aac284b2d036aad2a4
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Scott <github@humanleg.org.uk>
---
 pkgs/development/python-modules/tensorstore/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tensorstore/default.nix b/pkgs/development/python-modules/tensorstore/default.nix
index fdb5725372e6..5e8631062394 100644
--- a/pkgs/development/python-modules/tensorstore/default.nix
+++ b/pkgs/development/python-modules/tensorstore/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage rec {
     homepage = "https://google.github.io/tensorstore";
     changelog = "https://github.com/google/tensorstore/releases/tag/v${version}";
     license = licenses.asl20;
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
     maintainers = with maintainers; [ samuela ];
   };
 }
