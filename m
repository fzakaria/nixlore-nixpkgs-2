From: "Leon Schuermann" <leon@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupg22: fix version specification in meta description
Date: Wed, 08 Sep 2021 11:27:18 +0000
Message-ID: <137095.patch.80816dd63854@nixpkgs.nixlore.dev>
In-Reply-To: <137095@nixpkgs.nixlore.dev>
References: <137095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137095/commits/80816dd63854a7f2567f1d6efce64632eba38b45
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
index 1030ce3e7910..e44be81149ac 100644
--- a/pkgs/tools/security/gnupg/22.nix
+++ b/pkgs/tools/security/gnupg/22.nix
@@ -78,12 +78,12 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://gnupg.org";
-    description = "Modern (2.1) release of the GNU Privacy Guard, a GPL OpenPGP implementation";
+    description = "Modern (2.2) release of the GNU Privacy Guard, a GPL OpenPGP implementation";
     license = licenses.gpl3Plus;
     longDescription = ''
       The GNU Privacy Guard is the GNU project's complete and free
       implementation of the OpenPGP standard as defined by RFC4880.  GnuPG
-      "modern" (2.1) is the latest development with a lot of new features.
+      "modern" (2.2) is the latest development with a lot of new features.
       GnuPG allows to encrypt and sign your data and communication, features a
       versatile key management system as well as access modules for all kind of
       public key directories.  GnuPG, also known as GPG, is a command line tool
