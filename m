From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/generic: allowAlises -> allowAliases
Date: Sun, 07 Feb 2021 03:17:52 +0000
Message-ID: <112255.patch.5b278c2f48cc@nixpkgs.nixlore.dev>
In-Reply-To: <112255@nixpkgs.nixlore.dev>
References: <112255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112255/commits/5b278c2f48cc136cb8f383e133729a69e84a594a
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 139c9212b584..6203e8a87081 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -153,7 +153,7 @@ let
       }) mkDerivation;
 
       # Slated for deprecation in 21.11
-      lib = if config.allowAlises then builtins.trace
+      lib = if config.allowAliases then builtins.trace
         ( "Warning: `stdenv.lib` is deprecated and will be removed in the next release."
          + " Please use `pkgs.lib` instead."
          + " For more information see https://github.com/NixOS/nixpkgs/issues/108938")
