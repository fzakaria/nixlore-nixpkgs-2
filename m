From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] guile-ssh: reformat buildInputs
Date: Thu, 21 Sep 2023 17:19:43 +0000
Message-ID: <256541.patch.db9d0eddb8a8@nixpkgs.nixlore.dev>
In-Reply-To: <256541@nixpkgs.nixlore.dev>
References: <256541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256541/commits/db9d0eddb8a86273581511a8cc01597b0a1136eb
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/guile-modules/guile-ssh/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
index de3bbe2a24e3..1e8efd1e73d0 100644
--- a/pkgs/development/guile-modules/guile-ssh/default.nix
+++ b/pkgs/development/guile-modules/guile-ssh/default.nix
@@ -30,14 +30,13 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [
-    autoreconfHook pkg-config texinfo which
-  ];
-  buildInputs = [
-    guile
-  ];
-  propagatedBuildInputs = [
-    libssh
+    autoreconfHook
+    pkg-config
+    texinfo
+    which
   ];
+  buildInputs = [ guile ];
+  propagatedBuildInputs = [ libssh ];
 
   enableParallelBuilding = true;
 
