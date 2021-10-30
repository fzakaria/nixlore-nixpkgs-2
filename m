From: "retonlage" <retonlage@retonlage.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cpprestsdk: Refactor so as to make editorconfig happy
Date: Sat, 30 Oct 2021 18:16:33 +0000
Message-ID: <143876.patch.83e8331fca85@nixpkgs.nixlore.dev>
In-Reply-To: <143876@nixpkgs.nixlore.dev>
References: <143876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143876/commits/83e8331fca85d2a7d85b0ff7c71a0a74e2e673b3
X-GitHub-Login: retonlage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cpprestsdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/cpprestsdk/default.nix b/pkgs/development/libraries/cpprestsdk/default.nix
index f66c0109d51a..1a8bfcd72887 100644
--- a/pkgs/development/libraries/cpprestsdk/default.nix
+++ b/pkgs/development/libraries/cpprestsdk/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
     boost165 openssl zlib
   ];
   nativeBuildInputs = [
-    cmake gcc9 
+    cmake gcc9
   ];
   src = fetchFromGitHub {
     owner = "microsoft";
