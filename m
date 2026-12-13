From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeradius: 3.2.10 -> 3.2.11
Date: Sun, 13 Dec 2026 15:13:10 +0000
Message-ID: <601891.patch.01d43e0256e5@nixpkgs.nixlore.dev>
In-Reply-To: <601891@nixpkgs.nixlore.dev>
References: <601891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601891/commits/01d43e0256e59bc47f12a4cede3e23d68ddeb219
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 657482cf3b4191cd55b49255edd2d090f54551a0)
---
 pkgs/by-name/fr/freeradius/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeradius/package.nix b/pkgs/by-name/fr/freeradius/package.nix
index 638c4c0b677c..1ce05b0366e9 100644
--- a/pkgs/by-name/fr/freeradius/package.nix
+++ b/pkgs/by-name/fr/freeradius/package.nix
@@ -39,13 +39,13 @@ assert withRest -> withJson;
 
 stdenv.mkDerivation rec {
   pname = "freeradius";
-  version = "3.2.10";
+  version = "3.2.11";
 
   src = fetchFromGitHub {
     owner = "FreeRADIUS";
     repo = "freeradius-server";
     tag = "release_${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-+pFV6dDnL7T5G309cLACa+/0vGppCEdk3ghOQhgSjTs=";
+    hash = "sha256-Hhm8ne9ZY8K+mGNSzA3Gs4j7QBcaUxPPpleaJqfDcuU=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
