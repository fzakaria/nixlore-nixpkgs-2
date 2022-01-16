From: "Sebastian Pipping" <sebastian@pipping.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expat: 2.4.2 -> 2.4.3 (security)
Date: Sun, 16 Jan 2022 19:10:39 +0000
Message-ID: <155253.patch.890ea19c1b74@nixpkgs.nixlore.dev>
In-Reply-To: <155253@nixpkgs.nixlore.dev>
References: <155253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155253/commits/890ea19c1b74a68f4f3937048403136e5598933f
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/expat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/expat/default.nix b/pkgs/development/libraries/expat/default.nix
index d44783079f0f..6abbd9567478 100644
--- a/pkgs/development/libraries/expat/default.nix
+++ b/pkgs/development/libraries/expat/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "expat";
-  version = "2.4.2";
+  version = "2.4.3";
 
   src = fetchurl {
     url = "https://github.com/libexpat/libexpat/releases/download/R_${lib.replaceStrings ["."] ["_"] version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-vC/1j0nCmqx7/3BabBZ6gh8mxRIHn/CKxDL9D9ybsZk=";
+    sha256 = "sha256-sfnxsaXrsKyqiMn/eb+k4UWCO3iqUYXlxdhfBggkd4o=";
   };
 
   outputs = [ "out" "dev" ]; # TODO: fix referrers
