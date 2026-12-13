From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.protobuf: 5.36.2 -> 5.37.0
Date: Sun, 13 Dec 2026 22:58:55 +0000
Message-ID: <602108.patch.2e26469eb3d4@nixpkgs.nixlore.dev>
In-Reply-To: <602108@nixpkgs.nixlore.dev>
References: <602108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602108/commits/2e26469eb3d49f10daae5394a2aa06feeaacdf8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/protobuf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/protobuf/default.nix b/pkgs/development/php-packages/protobuf/default.nix
index 62126554dce0..6539a900838a 100644
--- a/pkgs/development/php-packages/protobuf/default.nix
+++ b/pkgs/development/php-packages/protobuf/default.nix
@@ -8,8 +8,8 @@
 buildPecl {
   pname = "protobuf";
 
-  version = "5.36.2";
-  sha256 = "sha256-8KF8Z94p3w+w5SFaOB35sVUSXhrOYlLdYXvxa0GU3Vs=";
+  version = "5.37.0";
+  sha256 = "sha256-4i8nEN1gu98Ag9Gc5+N34i7Qu29yCi9ojk6Uqyz+0DI=";
 
   buildInputs = [ pcre2 ];
 
