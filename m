From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default.nix: add trailing whitespace
Date: Fri, 22 May 2020 08:23:40 +0000
Message-ID: <88594.patch.663d8cd88c94@nixpkgs.nixlore.dev>
In-Reply-To: <88594@nixpkgs.nixlore.dev>
References: <88594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88594/commits/663d8cd88c9472db7f2fd43853a19344dbd9299d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/default.nix b/default.nix
index a74a01719c73..f7ada5ca6343 100644
--- a/default.nix
+++ b/default.nix
@@ -24,5 +24,4 @@ if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.
   ''
 
 else
-
-  import ./pkgs/top-level/impure.nix
+  import ./pkgs/top-level/impure.nix  
