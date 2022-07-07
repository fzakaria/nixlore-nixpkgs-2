From: "Klemens Nanni" <klemens@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] konversation: Remove maintainer
Date: Thu, 07 Jul 2022 21:52:29 +0000
Message-ID: <180595.patch.a3ec9636fbe6@nixpkgs.nixlore.dev>
In-Reply-To: <180595@nixpkgs.nixlore.dev>
References: <180595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180595/commits/a3ec9636fbe63b4fb1a3a8a4814ea435128932c1
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, no. I am no longer using IRC and thereby konversation.
https://github.com/NixOS/nixpkgs/pull/180595#issuecomment-1178683153
---
 pkgs/applications/kde/konversation.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/kde/konversation.nix b/pkgs/applications/kde/konversation.nix
index 696a44a8d3b9..4b224827e839 100644
--- a/pkgs/applications/kde/konversation.nix
+++ b/pkgs/applications/kde/konversation.nix
@@ -67,7 +67,6 @@ mkDerivation {
   meta = {
     description = "Integrated IRC client for KDE";
     license = with lib.licenses; [ gpl2 ];
-    maintainers = with lib.maintainers; [ fridh ];
     homepage = "https://konversation.kde.org";
   };
 }
