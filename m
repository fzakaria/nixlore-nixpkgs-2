From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutelyst: 2.14.2 -> 3.3.0
Date: Mon, 09 Aug 2021 17:04:03 +0000
Message-ID: <133275.patch.26162dbfa961@nixpkgs.nixlore.dev>
In-Reply-To: <133275@nixpkgs.nixlore.dev>
References: <133275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133275/commits/26162dbfa9610f1ad35bf90485580130e99941ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cutelyst/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/cutelyst/default.nix b/pkgs/development/libraries/cutelyst/default.nix
index d7fe4e92802b..dda7df455cf1 100644
--- a/pkgs/development/libraries/cutelyst/default.nix
+++ b/pkgs/development/libraries/cutelyst/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cutelyst";
-  version = "2.14.2";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "cutelyst";
     repo = "cutelyst";
     rev = "v${version}";
-    sha256 = "sha256-JUffOeUTeaZvEssP5hfSGipeRuQ7FzLF4bOizCFhe5o=";
+    sha256 = "sha256-kJvs4m1uxLuKMc3r7m66GIflH3mJKrfaXq3iDz0XDdY=";
   };
 
   nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
