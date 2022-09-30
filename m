From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] newsflash: sort buildInputs
Date: Fri, 30 Sep 2022 20:32:51 +0000
Message-ID: <193764.patch.2fa995612382@nixpkgs.nixlore.dev>
In-Reply-To: <193764@nixpkgs.nixlore.dev>
References: <193764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193764/commits/2fa9956123828c9e96020795ebfdbb7ce4f0e426
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/feedreaders/newsflash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
index 7eee526c3990..bdbdf0871f5f 100644
--- a/pkgs/applications/networking/feedreaders/newsflash/default.nix
+++ b/pkgs/applications/networking/feedreaders/newsflash/default.nix
@@ -10,8 +10,8 @@
 , glib
 , gtk4
 , libadwaita
-, libxml2
 , libhandy
+, libxml2
 , openssl
 , sqlite
 , webkitgtk
@@ -71,8 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk4
     libadwaita
-    libxml2
     libhandy
+    libxml2
     openssl
     sqlite
     webkitgtk
