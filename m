From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] newsflash: remove libhandy buildInput
Date: Fri, 30 Sep 2022 20:32:53 +0000
Message-ID: <193764.patch.cbb7831412ac@nixpkgs.nixlore.dev>
In-Reply-To: <193764@nixpkgs.nixlore.dev>
References: <193764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193764/commits/cbb7831412acb1d8912c2d655ce285cfec4f9263
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libadwaita is the successor to libhandy, so libhandy isn't needed
anymore
---
 pkgs/applications/networking/feedreaders/newsflash/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
index a8333f766151..0bf2c39e957e 100644
--- a/pkgs/applications/networking/feedreaders/newsflash/default.nix
+++ b/pkgs/applications/networking/feedreaders/newsflash/default.nix
@@ -10,7 +10,6 @@
 , glib
 , gtk4
 , libadwaita
-, libhandy
 , libxml2
 , openssl
 , sqlite
@@ -71,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk4
     libadwaita
-    libhandy
     libxml2
     openssl
     sqlite
