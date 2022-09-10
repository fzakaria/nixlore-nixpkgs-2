From: "Alias Gram" <aliasgram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatbuffers: 2.0.7 -> unstable-2022-09-11
Date: Sat, 10 Sep 2022 22:40:18 +0000
Message-ID: <190727.patch.53791096b1b1@nixpkgs.nixlore.dev>
In-Reply-To: <190727@nixpkgs.nixlore.dev>
References: <190727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190727/commits/53791096b1b1a3183bb51dad5808ffcab508849d
X-GitHub-Login: Algram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version with fix for the cmake integration has not yet been released: https://github.com/google/flatbuffers/issues/7499.
---
 pkgs/development/libraries/flatbuffers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/flatbuffers/default.nix b/pkgs/development/libraries/flatbuffers/default.nix
index 86ef77ee5ee8..9538911b5f57 100644
--- a/pkgs/development/libraries/flatbuffers/default.nix
+++ b/pkgs/development/libraries/flatbuffers/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "flatbuffers";
-  version = "2.0.7";
+  version = "unstable-2022-09-11";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "flatbuffers";
-    rev = "v${version}";
-    sha256 = "sha256-tIM6CdIPq++xFbpA22zDm3D4dT9soNDe/9GRY/FyLrw=";
+    rev = "56e60223c38af0f64ddc8aafad27dd3a28668e7c";
+    sha256 = "sha256-tIM6CdIPq++xFbpA22zDm3D4dT9soNDe/7GRY/FyLrw=";
   };
 
   nativeBuildInputs = [ cmake python3 ];
