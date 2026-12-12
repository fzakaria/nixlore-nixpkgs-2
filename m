From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boxfort: fix strictDeps attribute
Date: Sat, 12 Dec 2026 19:03:15 +0000
Message-ID: <601480.patch.8761090a94a7@nixpkgs.nixlore.dev>
In-Reply-To: <601480@nixpkgs.nixlore.dev>
References: <601480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601480/commits/8761090a94a70d06b6f99bb2eea0d22e996d02ea
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxfort/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boxfort/package.nix b/pkgs/by-name/bo/boxfort/package.nix
index 062cf4266cee..b3534819ed43 100644
--- a/pkgs/by-name/bo/boxfort/package.nix
+++ b/pkgs/by-name/bo/boxfort/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.1.9";
 
   __structuredAttrs = true;
-  __strictDeps = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Snaipe";
