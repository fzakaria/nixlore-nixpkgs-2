From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miopengemm: 5.4.1 -> 5.4.2
Date: Mon, 16 Jan 2023 13:00:54 +0000
Message-ID: <211087.patch.b8817fdeb095@nixpkgs.nixlore.dev>
In-Reply-To: <211087@nixpkgs.nixlore.dev>
References: <211087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211087/commits/b8817fdeb0955290b909aec92a2a7b4d80a1fa98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/miopengemm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/miopengemm/default.nix b/pkgs/development/libraries/miopengemm/default.nix
index 45c83021162c..ebef3685c6a9 100644
--- a/pkgs/development/libraries/miopengemm/default.nix
+++ b/pkgs/development/libraries/miopengemm/default.nix
@@ -31,7 +31,7 @@ let
   };
 in stdenv.mkDerivation (finalAttrs: {
   pname = "miopengemm";
-  version = "5.4.1";
+  version = "5.4.2";
 
   outputs = [
     "out"
