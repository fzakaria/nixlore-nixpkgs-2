From: "inty" <interruptinuse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torsocks: 2.3.0 -> 2.3.0-20210222
Date: Tue, 28 Dec 2021 20:57:50 +0000
Message-ID: <152504.patch.789729b9aea6@nixpkgs.nixlore.dev>
In-Reply-To: <152504@nixpkgs.nixlore.dev>
References: <152504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152504/commits/789729b9aea69efdf73d32ae833713937ea6d2fc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update torsocks to master.
---
 pkgs/tools/security/tor/torsocks.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/tor/torsocks.nix b/pkgs/tools/security/tor/torsocks.nix
index 22cfa51d4e52..0d0486f878bf 100644
--- a/pkgs/tools/security/tor/torsocks.nix
+++ b/pkgs/tools/security/tor/torsocks.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "torsocks";
-  version = "2.3.0";
+  version = "2.3.0-20210222";
 
   src = fetchgit {
     url    = meta.repositories.git;
-    rev    = "refs/tags/v${version}";
-    sha256 = "0x0wpcigf22sjxg7bm0xzqihmsrz51hl4v8xf91qi4qnmr4ny1hb";
+    rev    = "67cee6c7976b4e103e6f9c3a70e767ffe54368e0";
+    sha256 = "1bh50qx49928d7j7qql28wk2z1pndrz7hgirf08zm3f2zsxkg575";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
