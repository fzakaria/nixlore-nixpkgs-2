From: "Akira Komamura" <akira.komamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] atlas: 0.3.2 -> 0.3.3
Date: Tue, 01 Feb 2022 10:48:17 +0000
Message-ID: <157669.patch.41c73868c939@nixpkgs.nixlore.dev>
In-Reply-To: <157669@nixpkgs.nixlore.dev>
References: <157669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157669/commits/41c73868c9394a97cd0e5193c941bba95e46261e
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/atlas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/atlas/default.nix b/pkgs/tools/misc/atlas/default.nix
index 7ab9509de3df..e75947448f66 100644
--- a/pkgs/tools/misc/atlas/default.nix
+++ b/pkgs/tools/misc/atlas/default.nix
@@ -1,12 +1,12 @@
 { lib, buildGoPackage, fetchFromGitHub }:
 buildGoPackage rec {
   pname = "atlas";
-  version = "0.3.2";
+  version = "0.3.3";
   src = fetchFromGitHub {
     owner = "ariga";
     repo = "atlas";
     rev = "v${version}";
-    sha256 = "1wxfji28r100qnmryfixhg2n2mcvvl65vv50fqzhh2q576c0sh5h";
+    sha256 = "18ilqrnhm48bi511l9wb2vhcyyp12ajn9ks4s3jk567v0j8bph6b";
   };
 
   goPackagePath = "ariga.io/atlas";
