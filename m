From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/librsvg/default.nix
Date: Thu, 10 Nov 2022 18:17:43 +0000
Message-ID: <200567.patch.55fc7a253c21@nixpkgs.nixlore.dev>
In-Reply-To: <200567@nixpkgs.nixlore.dev>
References: <200567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200567/commits/55fc7a253c2151e7de588dd16b3636041bcb15b8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librsvg/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 1aae1ae3208b..6b174a7dfa4d 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     (lib.enableFeature withIntrospection "introspection")
-
     (lib.enableFeature withIntrospection "vala")
 
     "--enable-always-build-tests"
