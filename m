From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatty: 0.3.4 -> 0.4.0
Date: Sat, 11 Sep 2021 23:39:31 +0000
Message-ID: <137452.patch.ad20237f16de@nixpkgs.nixlore.dev>
In-Reply-To: <137452@nixpkgs.nixlore.dev>
References: <137452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137452/commits/ad20237f16de7fb19666554a3c17cca6b3017dc3
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/chatty/default.nix   | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/chatty/default.nix b/pkgs/applications/networking/instant-messengers/chatty/default.nix
index 8266434eb086..fe7881de9959 100644
--- a/pkgs/applications/networking/instant-messengers/chatty/default.nix
+++ b/pkgs/applications/networking/instant-messengers/chatty/default.nix
@@ -10,11 +10,14 @@
 , wrapGAppsHook
 , evolution-data-server
 , feedbackd
+, glibmm
+, gspell
 , gtk3
 , json-glib
 , libgcrypt
 , libhandy
 , libphonenumber
+, modemmanager
 , olm
 , pidgin
 , protobuf
@@ -24,14 +27,14 @@
 
 stdenv.mkDerivation rec {
   pname = "chatty";
-  version = "0.3.4";
+  version = "0.4.0";
 
   src = fetchFromGitLab {
     domain = "source.puri.sm";
     owner = "Librem5";
     repo = "chatty";
     rev = "v${version}";
-    sha256 = "0910f5bw75ph576gxbsd6ysdwnlk4ysdp0pml2i3mjqpcbkqfs3w";
+    sha256 = "12k1a5xrwd6zk4x0m53hbzggk695z3bpbzy1wcikzy0jvch7h13d";
   };
 
   postPatch = ''
@@ -51,11 +54,14 @@ stdenv.mkDerivation rec {
   buildInputs = [
     evolution-data-server
     feedbackd
+    glibmm
+    gspell
     gtk3
     json-glib
     libgcrypt
     libhandy
     libphonenumber
+    modemmanager
     olm
     pidgin
     protobuf
