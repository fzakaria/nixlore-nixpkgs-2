From: "Philippe Nguyen" <nphilou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] huggingface-hub: 0.0.18 -> 0.1.1
Date: Sat, 06 Nov 2021 14:42:08 +0000
Message-ID: <144886.patch.c3c66ab2e9d7@nixpkgs.nixlore.dev>
In-Reply-To: <144886@nixpkgs.nixlore.dev>
References: <144886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144886/commits/c3c66ab2e9d790bfaf31c7ac93148f9e89d8ec9a
X-GitHub-Login: nphilou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huggingface-hub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index 9744a7487300..a2afa52f53ff 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "huggingface-hub";
-  version = "0.0.18";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "huggingface_hub";
     rev = "v${version}";
-    sha256 = "sha256-SxA7rAdKuSrSYFIuxG81lblPJOL69Yx4rBccVrbQa/g=";
+    sha256 = "0nhrviwckh0qxrnjmssdqcy8vhqvg9smdb5swrwc1ckyd9n6wfxn";
   };
 
   nativeBuildInputs = [ packaging ];
