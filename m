From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutelyst: 2.14.2 -> 3.5.0
Date: Fri, 05 Aug 2022 08:55:23 +0000
Message-ID: <185208.patch.43f0ee7cdd48@nixpkgs.nixlore.dev>
In-Reply-To: <185208@nixpkgs.nixlore.dev>
References: <185208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185208/commits/43f0ee7cdd484fb8bb186581b0a023b212040686
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cutelyst/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/cutelyst/default.nix b/pkgs/development/libraries/cutelyst/default.nix
index 51336a9e1a55..7b5577e85cdb 100644
--- a/pkgs/development/libraries/cutelyst/default.nix
+++ b/pkgs/development/libraries/cutelyst/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cutelyst";
-  version = "2.14.2";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "cutelyst";
     repo = "cutelyst";
     rev = "v${version}";
-    sha256 = "sha256-JUffOeUTeaZvEssP5hfSGipeRuQ7FzLF4bOizCFhe5o=";
+    sha256 = "sha256-ekWP6vWj5NXFCoSv0f4nPPLy48Er3a6GKRDfNC2yXfc=";
   };
 
   nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
