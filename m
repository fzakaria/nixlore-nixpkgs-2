From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hwi: 1.2.1 -> 2.0.0
Date: Wed, 17 Mar 2021 08:01:08 +0000
Message-ID: <116592.patch.e1d2c4ce5843@nixpkgs.nixlore.dev>
In-Reply-To: <116592@nixpkgs.nixlore.dev>
References: <116592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116592/commits/e1d2c4ce584373e613433cb1b80a0b6264a4a2f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hwi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hwi/default.nix b/pkgs/development/python-modules/hwi/default.nix
index 7c34235a190b..08d15c09d526 100644
--- a/pkgs/development/python-modules/hwi/default.nix
+++ b/pkgs/development/python-modules/hwi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "hwi";
-  version = "1.2.1";
+  version = "2.0.0";
   disabled = pythonAtLeast "3.9";
 
   src = fetchFromGitHub {
     owner = "bitcoin-core";
     repo = "HWI";
     rev = version;
-    sha256 = "0fs3152lw7y5l9ssr5as8gd739m9lb7wxpv1vc5m77k5nw7l8ax5";
+    sha256 = "sha256-efEOMvj9Rjctdal5virSrb5QBwmoAyp8nra7K2FXFVU=";
   };
 
   postPatch = ''
