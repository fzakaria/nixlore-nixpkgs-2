From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fnott: 1.3.0 -> 1.4.0
Date: Fri, 07 Apr 2023 21:39:31 +0000
Message-ID: <225224.patch.c81315130268@nixpkgs.nixlore.dev>
In-Reply-To: <225224@nixpkgs.nixlore.dev>
References: <225224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225224/commits/c8131513026841e21253f65d24a74e699afeef5f
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removes the dot at the end of the description, which should not be
there per the style-guides.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/applications/misc/fnott/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
index 8c730a2b48b7..5a76ef9028ed 100644
--- a/pkgs/applications/misc/fnott/default.nix
+++ b/pkgs/applications/misc/fnott/default.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation rec {
   pname = "fnott";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "dnkl";
     repo = "fnott";
     rev = version;
-    sha256 = "sha256-6NMMU39v8+Ir3rf7kVwBdEOuYnZC1MqtZnim8+0A7wM=";
+    sha256 = "sha256-cJ7XmnC4x8lhZ+JRqobeQxTTps4Oz95zYdlFtr3KC1A=";
   };
 
   nativeBuildInputs = [
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://codeberg.org/dnkl/fnott";
-    description = "Keyboard driven and lightweight Wayland notification daemon for wlroots-based compositors.";
+    description = "Keyboard driven and lightweight Wayland notification daemon for wlroots-based compositors";
     license = licenses.mit;
     maintainers = with maintainers; [ polykernel ];
     platforms = platforms.linux;
