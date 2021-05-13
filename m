From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] davmail: gpl2 -> gpl2Plus
Date: Thu, 13 May 2021 16:24:49 +0000
Message-ID: <122856.patch.02d317a608f9@nixpkgs.nixlore.dev>
In-Reply-To: <122856@nixpkgs.nixlore.dev>
References: <122856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122856/commits/02d317a608f94a494fa9a9da3d158bff372579d3
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply hint form nixpkgs-hammer: unclear-gpl

gpl2 is a deprecated license, please check if project uses gpl2Plus or
gpl2Only and change meta.license accordingly.
---
 pkgs/applications/networking/davmail/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/davmail/default.nix b/pkgs/applications/networking/davmail/default.nix
index b3477af1cdfe..4adc508392af 100644
--- a/pkgs/applications/networking/davmail/default.nix
+++ b/pkgs/applications/networking/davmail/default.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation rec {
     description = "A Java application which presents a Microsoft Exchange server as local CALDAV, IMAP and SMTP servers";
     maintainers = [ maintainers.hinton ];
     platforms = platforms.all;
-    license = licenses.gpl2;
+    license = licenses.gpl2Plus;
   };
 }
