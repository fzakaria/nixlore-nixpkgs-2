From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llhttp: 9.0.1 -> 9.1.0
Date: Wed, 13 Sep 2023 10:49:26 +0000
Message-ID: <254928.patch.ec74ab7a2e5d@nixpkgs.nixlore.dev>
In-Reply-To: <254928@nixpkgs.nixlore.dev>
References: <254928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254928/commits/ec74ab7a2e5df60aeb124743e4979e57b7145914
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nodejs/llhttp/compare/release/v9.0.1...v9.1.0

Changelog: https://github.com/nodejs/llhttp/releases/tag/release/v9.1.0
---
 pkgs/development/libraries/llhttp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/llhttp/default.nix b/pkgs/development/libraries/llhttp/default.nix
index 413e70ee26af..11bc220aeeaf 100644
--- a/pkgs/development/libraries/llhttp/default.nix
+++ b/pkgs/development/libraries/llhttp/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "llhttp";
-  version = "9.0.1";
+  version = "9.1.0";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "llhttp";
     rev = "release/v${version}";
-    hash = "sha256-cXqc6/lQUhp9GV8msXsPokd6OGSczvz8uAXkM16GEE0=";
+    hash = "sha256-DWRo9mVpmty/Ec+pKqPTZqwOlYJD+SmddwEui7P/694=";
   };
 
   nativeBuildInputs = [
