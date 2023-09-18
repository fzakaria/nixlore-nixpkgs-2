From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] staruml: 6.0.0 -> 6.0.1
Date: Mon, 18 Sep 2023 20:53:48 +0000
Message-ID: <255968.patch.839b721ba2e5@nixpkgs.nixlore.dev>
In-Reply-To: <255968@nixpkgs.nixlore.dev>
References: <255968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255968/commits/839b721ba2e5fd366e945759610e78a2df0f7525
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/staruml/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
index 57584ff7c90e..6160d2159a49 100644
--- a/pkgs/tools/misc/staruml/default.nix
+++ b/pkgs/tools/misc/staruml/default.nix
@@ -24,13 +24,12 @@ let
   ];
 in
 stdenv.mkDerivation rec {
-  version = "6.0.0";
+  version = "6.0.1";
   pname = "staruml";
 
-  src =
-    fetchurl {
+  src = fetchurl {
       url = "https://files.staruml.io/releases-v6/StarUML_${version}_amd64.deb";
-      sha256 = "sha256-g35d9YcZrP4D8X9NU84Fz0qmb/2lUUOuZ30iIwgThA0=";
+      sha256 = "sha256-LxulOfYjdJrDjRL661S0W9slIXvhLc+kXZN6e3TfXVs=";
     };
 
   nativeBuildInputs = [ wrapGAppsHook dpkg ];
