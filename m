From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdlib: 1.8.10 -> 1.8.15
Date: Wed, 02 Aug 2023 02:09:17 +0000
Message-ID: <246685.patch.c05bc37490b3@nixpkgs.nixlore.dev>
In-Reply-To: <246685@nixpkgs.nixlore.dev>
References: <246685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246685/commits/c05bc37490b3e8cefe4681575e8888ed33892e54
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tdlib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
index 575d8f4c4e0c..9388fb65afb1 100644
--- a/pkgs/development/libraries/tdlib/default.nix
+++ b/pkgs/development/libraries/tdlib/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "tdlib";
-  version = "1.8.10";
+  version = "1.8.15";
 
   src = fetchFromGitHub {
     owner = "tdlib";
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
     # The tdlib authors do not set tags for minor versions, but
     # external programs depending on tdlib constrain the minor
     # version, hence we set a specific commit with a known version.
-    rev = "93c42f6d7c1209937431469f80427d48907f1b8d";
-    hash = "sha256-vdaVnC26txUBp8rlqx1CdLHlNlack3XXYdfFal1VLh4=";
+    rev = "2e5319ff360cd2d6dab638a7e0370fe959e4201b";
+    hash = "sha256-+pLg+VQdSknFGd24V7G5E/6WGBv0n30Fd18BwJhrKn0";
   };
 
   buildInputs = [ gperf openssl readline zlib ];
