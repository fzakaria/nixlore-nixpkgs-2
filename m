From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicorn: 2.0.0-rc5 -> 2.0.0-rc6
Date: Sat, 09 Apr 2022 22:17:38 +0000
Message-ID: <168063.patch.8383c837c4e1@nixpkgs.nixlore.dev>
In-Reply-To: <168063@nixpkgs.nixlore.dev>
References: <168063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168063/commits/8383c837c4e1c7d844bb979c013a839c567edb0a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/unicorn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/unicorn/default.nix b/pkgs/development/libraries/unicorn/default.nix
index 30ceba76163e..a1b919bfbd41 100644
--- a/pkgs/development/libraries/unicorn/default.nix
+++ b/pkgs/development/libraries/unicorn/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "unicorn";
-  version = "2.0.0-rc5";
+  version = "2.0.0-rc6";
 
   src = fetchFromGitHub {
     owner = "unicorn-engine";
     repo = pname;
     rev = version;
-    sha256 = "1q9k8swnq4qsi54zdfaap69z56w3yj4n4ggm9pscmmmr69nply5f";
+    sha256 = "1gqlc2y6qgiby9z3f1yv3ngz8rv8zn2fxfjrl124n72gm50b37yw";
   };
 
   nativeBuildInputs = [ pkg-config cmake ];
