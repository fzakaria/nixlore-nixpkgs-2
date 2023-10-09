From: "Beisenherz, Steffen [CBC]" <steffen.beisenherz@rtl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: 0.71.0 -> 0.72.1
Date: Mon, 09 Oct 2023 14:50:07 +0000
Message-ID: <260003.patch.5529e5a86bf0@nixpkgs.nixlore.dev>
In-Reply-To: <260003@nixpkgs.nixlore.dev>
References: <260003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260003/commits/5529e5a86bf0411fb5c81eb787630a82cb8a686d
X-GitHub-Login: beisenherz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/outline/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
index d879bc589c3a..16dcf34af4ef 100644
--- a/pkgs/servers/web-apps/outline/default.nix
+++ b/pkgs/servers/web-apps/outline/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "outline";
-  version = "0.71.0";
+  version = "0.72.1";
 
   src = fetchFromGitHub {
     owner = "outline";
     repo = "outline";
     rev = "v${version}";
-    hash = "sha256-vwYq5b+cMYf/gnpCwLEpErYKqYw/RwcvyBjhp+5+bTY=";
+    hash = "sha256-+pkYh77bMnAUg/gyBbWSYsmnVrWCbrGKxdlxUTaVBrw";
   };
 
   nativeBuildInputs = [ makeWrapper yarn2nix-moretea.fixup_yarn_lock ];
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
-    hash = "sha256-j9iaxXfMlG9dT6fvYgPQg6Y0QvCRiBU1peO0YgsGHOY=";
+    hash = "sha256-u7N1kituTZUEDKtlUo6zkNw9XcrEMDeNjRpI/pe93V4";
   };
 
   configurePhase = ''
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.getoutline.com/";
     changelog = "https://github.com/outline/outline/releases";
     license = licenses.bsl11;
-    maintainers = with maintainers; [ cab404 yrd xanderio ];
+    maintainers = with maintainers; [ cab404 yrd xanderio sironheart ];
     platforms = platforms.linux;
   };
 }
