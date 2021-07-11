From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Revert "fdroidserver: remove uneeded pyasn1-modules"
Date: Sun, 11 Jul 2021 11:56:08 +0000
Message-ID: <129931.patch.8dc8b1ca31dc@nixpkgs.nixlore.dev>
In-Reply-To: <129931@nixpkgs.nixlore.dev>
References: <129931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129931/commits/8dc8b1ca31dc60e0332896d2616aeaab529e8813
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8e8d444239b2e0c2bbeced55442f2fe89c9295da.
---
 pkgs/development/tools/fdroidserver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index 4749884edbb2..4e0ae856979c 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -41,6 +41,7 @@ python.pkgs.buildPythonApplication rec {
     paramiko
     pillow
     pyasn1
+    pyasn1-modules
     python-vagrant
     pyyaml
     qrcode
