From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gruut-ipa: 0.9.3 -> 0.10.0
Date: Fri, 23 Jul 2021 00:13:13 +0000
Message-ID: <131148.patch.1a80e4bf9784@nixpkgs.nixlore.dev>
In-Reply-To: <131148@nixpkgs.nixlore.dev>
References: <131148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131148/commits/1a80e4bf9784b75e71330521284993775e6e9c03
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gruut-ipa/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gruut-ipa/default.nix b/pkgs/development/python-modules/gruut-ipa/default.nix
index 50140ef8308d..8fa861ce3431 100644
--- a/pkgs/development/python-modules/gruut-ipa/default.nix
+++ b/pkgs/development/python-modules/gruut-ipa/default.nix
@@ -7,14 +7,15 @@
 
 buildPythonPackage rec {
   pname = "gruut-ipa";
-  version = "0.9.3";
+  version = "0.10.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-d/AbvgAD3GHXpwhqjT5Xt9q7Kix+eFMX4kW2BywZWX0=";
+    # https://github.com/rhasspy/gruut-ipa/issues/3
+    rev = "3791c76a24dbcc745f143603f37292c0b346228d";
+    sha256 = "1zygylddlzkr1rlahzw0dip20par56zglk13wp75ylyicijrd00k";
   };
 
   postPatch = ''
