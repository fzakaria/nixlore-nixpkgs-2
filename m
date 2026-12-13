From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jello: 2.0.0 -> 2.1.0
Date: Sun, 13 Dec 2026 04:19:51 +0000
Message-ID: <601668.patch.07acfc7659b6@nixpkgs.nixlore.dev>
In-Reply-To: <601668@nixpkgs.nixlore.dev>
References: <601668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601668/commits/07acfc7659b6f7de7e4d96652a17f5c12c6e46f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jello/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jello/default.nix b/pkgs/development/python-modules/jello/default.nix
index 94be2fe90c27..ba5e06467204 100644
--- a/pkgs/development/python-modules/jello/default.nix
+++ b/pkgs/development/python-modules/jello/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "jello";
-  version = "2.0.0";
+  version = "2.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kellyjonbrazil";
     repo = "jello";
     tag = "v${version}";
-    hash = "sha256-ew2+wAM5e0bvaxK5YbfrOAdXuYHRDDwx+mRufkQhpFw=";
+    hash = "sha256-8W6oixI3IEx86Iw/HtRoDzDRokCn9vrcsoUIgqLo/xc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
