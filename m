From: "Janez Troha" <239513+dz0ny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update snuffleupagus
Date: Wed, 08 Feb 2023 10:13:32 +0000
Message-ID: <215279.patch.9059ff5f4b2e@nixpkgs.nixlore.dev>
In-Reply-To: <215279@nixpkgs.nixlore.dev>
References: <215279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215279/commits/9059ff5f4b2e3f80a0e4c6edc16d5ad0faccf1b2
X-GitHub-Login: dz0ny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates snuffleupagus extension to the new version

- Fixes various memory leaks and crashes
- Adds new suhosin rules
---
 pkgs/development/php-packages/snuffleupagus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
index 7a1c401b93aa..6a4358071480 100644
--- a/pkgs/development/php-packages/snuffleupagus/default.nix
+++ b/pkgs/development/php-packages/snuffleupagus/default.nix
@@ -8,12 +8,12 @@
 
 buildPecl rec {
   pname = "snuffleupagus";
-  version = "0.7.0";
+  version = "0.9.0";
   src = fetchFromGitHub {
     owner = "jvoisin";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1la6wa9xznc110b7isiy502x71mkvhisq6m8llhczpq4rs4nbcw2";
+    sha256 = "1a4PYJ/j9BsoeF5V/KKGu7rqsL3YMo/FbaCBfNc4bfw=";
   };
 
   buildInputs = [
