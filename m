From: "jz8132543" <i@dora.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] postgresql15Packages.repmgr: 5.3.2 -> 5.4.0
Date: Fri, 19 May 2023 16:35:20 +0000
Message-ID: <232856.patch.2992732b8121@nixpkgs.nixlore.dev>
In-Reply-To: <232856@nixpkgs.nixlore.dev>
References: <232856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232856/commits/2992732b8121707ce5ad63be67936a9e3bd1d762
X-GitHub-Login: jz8132543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/repmgr.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/repmgr.nix
index f849e62e367e..cea30841708b 100644
--- a/pkgs/servers/sql/postgresql/ext/repmgr.nix
+++ b/pkgs/servers/sql/postgresql/ext/repmgr.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, fetchFromGitHub
+{ lib
+, stdenv
+, fetchFromGitHub
 , postgresql
 , openssl
 , zlib
@@ -8,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "repmgr";
-  version = "5.3.2";
+  version = "5.4.0";
 
   src = fetchFromGitHub {
-    owner = "2ndQuadrant";
+    owner = "EnterpriseDB";
     repo = "repmgr";
     rev = "v${version}";
-    sha256 = "sha256-M8FMin9y6nAiPYeT5pUUy0KyZ1dkuH708GshZ6GoXXw=";
+    sha256 = "sha256-QUxLqCZIopvqDncpaA8bxm9MHvO6R6jPrcd8hF8lqQs=";
   };
 
   nativeBuildInputs = [ flex ];
