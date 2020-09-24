From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] tellico: do not import kdeApplications
Date: Thu, 24 Sep 2020 14:31:57 +0000
Message-ID: <98657.patch.8209ea2b95c0@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/8209ea2b95c0016f6d71d041d4bf73e8a2efb267
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tellico/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/tellico/default.nix b/pkgs/applications/misc/tellico/default.nix
index 401f1f1d7188..3721d8f8be7b 100644
--- a/pkgs/applications/misc/tellico/default.nix
+++ b/pkgs/applications/misc/tellico/default.nix
@@ -1,7 +1,6 @@
 { lib
 , fetchurl
 , mkDerivation
-, kdeApplications
 , kinit
 , kdelibs4support
 , solid
@@ -15,6 +14,7 @@
 , exempi
 , extra-cmake-modules
 , libcdio
+, libkcddb
 , poppler
 , makeWrapper
 , kdoctools
@@ -53,7 +53,7 @@ mkDerivation rec {
     exempi
     extra-cmake-modules
     libcdio
-    kdeApplications.libkcddb
+    libkcddb
     poppler
   ];
 
