From: "John Rinehart" <john.rinehart@ardanlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 9.0.4 -> 9.0.5
Date: Wed, 13 Oct 2021 15:51:07 +0000
Message-ID: <141534.patch.e7cc807d1ab9@nixpkgs.nixlore.dev>
In-Reply-To: <141534@nixpkgs.nixlore.dev>
References: <141534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141534/commits/e7cc807d1ab97ccec20e052444b3f3f2e4190485
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/postman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index fed502e8388b..0ec3754bffdc 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "postman";
-  version = "9.0.4";
+  version = "9.0.5";
 
   src = fetchurl {
     url = "https://dl.pstmn.io/download/version/${version}/linux64";
-    sha256 = "9OX1rSNWq2YJQBCt64iE4osZvfVajgEC2F28w7HSs3U=";
+    sha256 = "1z28v5vrjld99ydai66k8hw01x54647324ax459bvblw989lzp7v";
     name = "${pname}.tar.gz";
   };
 
