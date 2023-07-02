From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sexp: 0.8.6 -> 0.8.7
Date: Sun, 02 Jul 2023 07:06:42 +0000
Message-ID: <241050.patch.c088433c2f9a@nixpkgs.nixlore.dev>
In-Reply-To: <241050@nixpkgs.nixlore.dev>
References: <241050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241050/commits/c088433c2f9a3dfecaa2c53c4861cc5040291bf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sexp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sexp/default.nix b/pkgs/development/libraries/sexp/default.nix
index 9f9eb1f8973c..38ced9a5120b 100644
--- a/pkgs/development/libraries/sexp/default.nix
+++ b/pkgs/development/libraries/sexp/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sexp";
-  version = "0.8.6";
+  version = "0.8.7";
 
   src = fetchFromGitHub {
     owner = "rnpgp";
     repo = "sexp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NpDSoBxEM8g/SugLmT8E5+YZPDFIGHa4eXLjdzQxaiw=";
+    hash = "sha256-E1ESN3JKCWYBt1o37d7EVcgARnwGKS6mxua+0m1RMlM=";
   };
 
   buildInputs = [ zlib bzip2 ];
