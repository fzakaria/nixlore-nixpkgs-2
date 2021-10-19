From: "Jared Beller" <jbellerb@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pounce: 2.5 -> 3.0
Date: Tue, 19 Oct 2021 14:23:35 +0000
Message-ID: <142216.patch.05f41aedbbd9@nixpkgs.nixlore.dev>
In-Reply-To: <142216@nixpkgs.nixlore.dev>
References: <142216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142216/commits/05f41aedbbd9586c54587b5b67c5b5660f370944
X-GitHub-Login: waves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pounce/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/pounce/default.nix b/pkgs/servers/pounce/default.nix
index 68b2779c7fa4..0d01f9cb7c49 100644
--- a/pkgs/servers/pounce/default.nix
+++ b/pkgs/servers/pounce/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pounce";
-  version = "2.5";
+  version = "3.0";
 
   src = fetchzip {
     url = "https://git.causal.agency/pounce/snapshot/pounce-${version}.tar.gz";
-    sha256 = "0swbncsm888r95dwk13v1vii5sr3gah817dfah5v7zs8lsv1kgv5";
+    sha256 = "17vmbfr7ika6kmq9jqa3rpd4cr71arapav7hlmggnj7a9yw5b9mg";
   };
 
   buildInputs = [ libressl ];
