From: "Jasper" <39903+jbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Syntax...
Date: Sun, 15 Aug 2021 00:59:57 +0000
Message-ID: <134091.patch.367180e23d55@nixpkgs.nixlore.dev>
In-Reply-To: <134091@nixpkgs.nixlore.dev>
References: <134091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134091/commits/367180e23d5599fc70d1140d1c5452f34f7eb1c7
X-GitHub-Login: jbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libnice/default.nix b/pkgs/development/libraries/libnice/default.nix
index 541e298de1a8..2b3481031116 100644
--- a/pkgs/development/libraries/libnice/default.nix
+++ b/pkgs/development/libraries/libnice/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     openssl
-  ] ++ optional !stdenv.isDarwin gupnp-igd;
+  ] ++ optional (!stdenv.isDarwin) gupnp-igd;
 
   propagatedBuildInputs = [
     glib
