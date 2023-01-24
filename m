From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.cloudsmith-api: fix package name
Date: Tue, 24 Jan 2023 16:55:36 +0000
Message-ID: <212456.patch.5a80f1da5787@nixpkgs.nixlore.dev>
In-Reply-To: <212456@nixpkgs.nixlore.dev>
References: <212456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212456/commits/5a80f1da5787a63c4d4578a5d84548123bbfbe74
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ckie <25263210+ckiee@users.noreply.github.com>
---
 pkgs/development/python-modules/cloudsmith-api/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cloudsmith-api/default.nix b/pkgs/development/python-modules/cloudsmith-api/default.nix
index 05eb2348cc7a..285e90c22526 100644
--- a/pkgs/development/python-modules/cloudsmith-api/default.nix
+++ b/pkgs/development/python-modules/cloudsmith-api/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "0";
+  pname = "cloudsmith-api";
   version = "2.0.1";
   format = "wheel";
 
