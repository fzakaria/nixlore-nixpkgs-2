From: "tshaynik" <tshaynik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaidan: add long description
Date: Mon, 06 Sep 2021 17:07:39 +0000
Message-ID: <136916.patch.e473a73eed41@nixpkgs.nixlore.dev>
In-Reply-To: <136916@nixpkgs.nixlore.dev>
References: <136916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136916/commits/e473a73eed41d3d40d0477e12ce908dd84369ee7
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a long description based on the about section
at https://www.kaidan.im/
---
 .../networking/instant-messengers/kaidan/default.nix     | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/kaidan/default.nix b/pkgs/applications/networking/instant-messengers/kaidan/default.nix
index 74449ae705e3..fc14f77198b5 100644
--- a/pkgs/applications/networking/instant-messengers/kaidan/default.nix
+++ b/pkgs/applications/networking/instant-messengers/kaidan/default.nix
@@ -49,6 +49,15 @@ mkDerivation rec {
 
   meta = with lib; {
     description = "User-friendly and modern chat app, using XMPP";
+    longDescription = ''
+       Kaidan is a user-friendly and modern chat app for every device. It uses
+       the open communication protocol XMPP (Jabber). Unlike other chat apps,
+       you are not dependent on one specific service provider.
+
+       Kaidan does not have all basic features yet and has still some
+       stability issues. Current features include audio messages, video
+       messages, and file sharing.
+    '';
     homepage = "https://www.kaidan.im";
     license = with licenses; [
       gpl3Plus
