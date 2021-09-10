From: "Jared Beller" <jbellerb@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pounce: 2.4 -> 2.5
Date: Fri, 10 Sep 2021 16:03:01 +0000
Message-ID: <137291.patch.1a15ce8099cd@nixpkgs.nixlore.dev>
In-Reply-To: <137291@nixpkgs.nixlore.dev>
References: <137291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137291/commits/1a15ce8099cdbb543eaf30540ff3fbb292048af2
X-GitHub-Login: waves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pounce/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/pounce/default.nix b/pkgs/servers/pounce/default.nix
index 8e1b0864c9bc..68b2779c7fa4 100644
--- a/pkgs/servers/pounce/default.nix
+++ b/pkgs/servers/pounce/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pounce";
-  version = "2.4";
+  version = "2.5";
 
   src = fetchzip {
     url = "https://git.causal.agency/pounce/snapshot/pounce-${version}.tar.gz";
-    sha256 = "sha256-bEObiqgkSarYILwZE70OjRyEUy3QZg+FLocWljFRGNc=";
+    sha256 = "0swbncsm888r95dwk13v1vii5sr3gah817dfah5v7zs8lsv1kgv5";
   };
 
   buildInputs = [ libressl ];
