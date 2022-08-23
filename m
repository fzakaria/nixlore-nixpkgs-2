From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] removed comment
Date: Tue, 23 Aug 2022 04:51:27 +0000
Message-ID: <187950.patch.1e44ab0858b5@nixpkgs.nixlore.dev>
In-Reply-To: <187950@nixpkgs.nixlore.dev>
References: <187950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187950/commits/1e44ab0858b52fb983fc01998ef00dd18835944b
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nng/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/nng/default.nix b/pkgs/development/libraries/nng/default.nix
index f68417e84ba4..69fde25bb5c9 100644
--- a/pkgs/development/libraries/nng/default.nix
+++ b/pkgs/development/libraries/nng/default.nix
@@ -8,7 +8,6 @@ stdenv.mkDerivation rec {
     owner = "nanomsg";
     repo = "nng";
     rev = "v${version}";
-    #rev = "169221da8d53b2ca4fda76f894bee8505887a7c6";
     sha256 = "sha256-qbjMLpPk5FxH710Mf8AIraY0mERbaxVVhTT94W0EV+k=";
   };
 
