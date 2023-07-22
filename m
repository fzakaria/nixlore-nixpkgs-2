From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openssl_3_1: 3.1.1 -> 3.1.2
Date: Sat, 22 Jul 2023 20:00:37 +0000
Message-ID: <244893.patch.9cf9b9d897fa@nixpkgs.nixlore.dev>
In-Reply-To: <244893@nixpkgs.nixlore.dev>
References: <244893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244893/commits/9cf9b9d897faa0ad9322a764c823cd5f2126ec63
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 3a420168f0d3..7e5ab95d74e5 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -278,8 +278,8 @@ in {
   };
 
   openssl_3_1 = common {
-    version = "3.1.1";
-    hash = "sha256-s6phM0IzuFK2PdsEjfGBF3wsZZ651DdgCBGPnAjQdnQ=";
+    version = "3.1.2";
+    hash = "sha256-oM5puLl+pqNblodSNapFO5Zro8uory3iNlfYtnZ9ZTk=";
     patches = [
       ./3.0/nix-ssl-cert-file.patch
 
