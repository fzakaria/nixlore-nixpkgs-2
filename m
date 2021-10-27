From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cbqn: 0.pre+unstable=2021-10-09 -> 0.pre+date=2021-10-20
Date: Wed, 27 Oct 2021 03:05:11 +0000
Message-ID: <143068.patch.294b4360a073@nixpkgs.nixlore.dev>
In-Reply-To: <143068@nixpkgs.nixlore.dev>
References: <143068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143068/commits/294b4360a07309cd912136017f19b3cf6b322ea7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/bqn/cbqn/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
index 4d414dc04e1d..6bdcca127458 100644
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/default.nix
@@ -19,13 +19,13 @@ assert genBytecode -> ((bqn-path != null) && (mbqn-source != null));
 
 stdenv.mkDerivation rec {
   pname = "cbqn" + lib.optionalString (!genBytecode) "-standalone";
-  version = "0.pre+unstable=2021-10-09";
+  version = "0.pre+date=2021-10-20";
 
   src = fetchFromGitHub {
     owner = "dzaima";
     repo = "CBQN";
-    rev = "debc4e2afe313a3c54133df9f26969c2927dc8aa";
-    hash = "sha256-ixFDmtq6hd2enmPbBT0JCv1bmxt84zle4zPQzz+rMCI=";
+    rev = "f50b8ab503d05cccb6ff61df52f2625df3292a9e";
+    hash = "sha256-pxToXVIKYS9P2TnGMGmKfJmAP54GVPVls9bm9tmS21s=";
   };
 
   dontConfigure = true;
