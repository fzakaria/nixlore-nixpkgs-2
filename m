From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinjection: 3.10.0 -> unstable-2021-04-09
Date: Thu, 21 Apr 2022 14:56:32 +0000
Message-ID: <169592.patch.abcba1437c03@nixpkgs.nixlore.dev>
In-Reply-To: <169592@nixpkgs.nixlore.dev>
References: <169592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169592/commits/abcba1437c030623c880e993ca798738f59407a0
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libinjection/default.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/libinjection/default.nix b/pkgs/development/libraries/libinjection/default.nix
index 81a1398147ba..41aa98b9dd66 100644
--- a/pkgs/development/libraries/libinjection/default.nix
+++ b/pkgs/development/libraries/libinjection/default.nix
@@ -1,19 +1,19 @@
 { lib, stdenv, fetchFromGitHub
-, python2
+, python3
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname   = "libinjection";
-  version = "3.10.0";
+  version = "unstable-2021-04-09";
 
   src = fetchFromGitHub {
-    owner  = "client9";
-    repo   = pname;
-    rev    = "refs/tags/v${version}";
-    sha256 = "0chsgam5dqr9vjfhdcp8cgk7la6nf3lq44zs6z6si98cq743550g";
+    owner = "libinjection";
+    repo  = "libinjection";
+    rev   = "49904c42a6e68dc8f16c022c693e897e4010a06c";
+    hash  = "sha256-Y6ZPxjJUBn2P5UdejJdUuBvrSHaUoIs3lZo14gCB16Y=";
   };
 
-  nativeBuildInputs = [ python2 ];
+  nativeBuildInputs = [ python3 ];
 
   strictDeps = true;
 
