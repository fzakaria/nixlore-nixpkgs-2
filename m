From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.xkbcommon: 0.4 -> 0.8
Date: Tue, 17 Jan 2023 08:21:47 +0000
Message-ID: <211199.patch.c52ffef313da@nixpkgs.nixlore.dev>
In-Reply-To: <211199@nixpkgs.nixlore.dev>
References: <211199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211199/commits/c52ffef313daddf0ed331fd37b04f6a295a39e67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xkbcommon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xkbcommon/default.nix b/pkgs/development/python-modules/xkbcommon/default.nix
index 580ad3921905..6de7a435a6f7 100644
--- a/pkgs/development/python-modules/xkbcommon/default.nix
+++ b/pkgs/development/python-modules/xkbcommon/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonPackage rec {
   pname = "xkbcommon";
-  version = "0.4";
+  version = "0.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "V5LMaX5TPhk9x4ZA4MGFzDhUiC6NKPo4uTbW6Q7mdVw=";
+    sha256 = "sha256-W+WXO/W3UlaHpN9shHibQhWQ1/fPkq5W8qqxd7eV1RY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
