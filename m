From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lnkparse3: 1.6.0 -> 1.7.0
Date: Mon, 14 Dec 2026 00:55:48 +0000
Message-ID: <602144.patch.07d21be8f70c@nixpkgs.nixlore.dev>
In-Reply-To: <602144@nixpkgs.nixlore.dev>
References: <602144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602144/commits/07d21be8f70c4d4eebcab63342016d09b0aba501
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lnkparse3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lnkparse3/default.nix b/pkgs/development/python-modules/lnkparse3/default.nix
index fb3563b96706..c15c41578ff9 100644
--- a/pkgs/development/python-modules/lnkparse3/default.nix
+++ b/pkgs/development/python-modules/lnkparse3/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "lnkparse3";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Matmaus";
     repo = "LnkParse3";
     tag = "v${version}";
-    hash = "sha256-nTU6FMHM0hRwHBgszixZLArbhKKJmtwUXZC8ZW1KOvk=";
+    hash = "sha256-+2EUJg2HKypD2v4YQAICp/5/L5fMOIRYQzcingP2ve4=";
   };
 
   build-system = [ setuptools ];
