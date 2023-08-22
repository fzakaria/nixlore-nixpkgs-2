From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] arrayfire: 3.9.0-pre -> 3.9.0
Date: Tue, 22 Aug 2023 12:06:03 +0000
Message-ID: <250753.patch.8fc2536265bd@nixpkgs.nixlore.dev>
In-Reply-To: <250753@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753/commits/8fc2536265bd4a887a406fe11793e691f8e76b6e
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrayfire/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
index 269b5a4e950a3..e957eed1c6d47 100644
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -40,13 +40,13 @@ assert blas.isILP64 == false;
 
 stdenv.mkDerivation rec {
   pname = "arrayfire";
-  version = "3.9.0-pre";
+  version = "3.9.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = "d2a66367d859cdb554f2374e29d39c88d5fff978";
-    hash = "sha256-9r1w0U9MvhduHwBpEWpqkrQPawd94EY3FAqSJghi09I=";
+    rev = "v3.9.0";
+    hash = "sha256-80fxdkaeAQ5u0X/UGPaI/900cdkZ/vXNcOn5tkZ+C3Y=";
   };
 
   # We cannot use the clfft from Nixpkgs because ArrayFire maintain a fork
