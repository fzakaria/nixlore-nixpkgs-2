From: "Simon Bruder" <simon@sbruder.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: 2.5.0 -> 2.6.0
Date: Sat, 15 Jan 2022 09:34:27 +0000
Message-ID: <155090.patch.9b394d9dbff1@nixpkgs.nixlore.dev>
In-Reply-To: <155090@nixpkgs.nixlore.dev>
References: <155090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155090/commits/9b394d9dbff1223393052b3b7f789a64f0a6d9d4
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also changes the owner of the GitHub repository, because the
repository has moved to a different organisation. The old GitHub page
redirects to the new location.
---
 pkgs/misc/emulators/fceux/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/fceux/default.nix b/pkgs/misc/emulators/fceux/default.nix
index 73426401eca9..c2ff8ebdadaa 100644
--- a/pkgs/misc/emulators/fceux/default.nix
+++ b/pkgs/misc/emulators/fceux/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fceux";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
-    owner = "TASVideos";
+    owner = "TASEmulators";
     repo = pname;
     rev = "${pname}-${version}";
-    sha256 = "sha256-k9GkG+HLscSv9Ar58gdj4+WvXRchGqeDcvgiKyxEMHs=";
+    sha256 = "sha256-FNcybq0EFN0tWgWxzwEJQMpsnpvdRxDYnIWDXW2fXkw=";
   };
 
   nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
