From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kalendar: fix missing dependencies
Date: Thu, 08 Dec 2022 16:08:59 +0000
Message-ID: <205149.patch.f15577cd3f92@nixpkgs.nixlore.dev>
In-Reply-To: <205149@nixpkgs.nixlore.dev>
References: <205149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205149/commits/f15577cd3f92b1969f59fe9ac1cceda30d83fca0
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kalendar.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/kde/kalendar.nix b/pkgs/applications/kde/kalendar.nix
index a762d605a32b..eb5649a32252 100644
--- a/pkgs/applications/kde/kalendar.nix
+++ b/pkgs/applications/kde/kalendar.nix
@@ -35,6 +35,10 @@
 , akonadi-contacts
 , akonadi-calendar-tools
 , kdepim-runtime
+, gpgme
+, pimcommon
+, mailcommon
+, messagelib
 }:
 
 mkDerivation rec {
@@ -76,6 +80,11 @@ mkDerivation rec {
     akonadi-contacts
     akonadi-calendar-tools
     kdepim-runtime
+
+    gpgme
+    pimcommon
+    mailcommon
+    messagelib
   ];
 
   propagatedUserEnvPkgs = [ akonadi kdepim-runtime akonadi-search ];
