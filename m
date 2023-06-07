From: "Servilio Afre Puentes" <servilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.nbxmpp: add changelog URL
Date: Wed, 07 Jun 2023 19:37:40 +0000
Message-ID: <236505.patch.37e602b8450b@nixpkgs.nixlore.dev>
In-Reply-To: <236505@nixpkgs.nixlore.dev>
References: <236505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236505/commits/37e602b8450b53cf27a0720cd7d8d584e4d72813
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbxmpp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
index bd8691857fa8..d8af40ff5ca5 100644
--- a/pkgs/development/python-modules/nbxmpp/default.nix
+++ b/pkgs/development/python-modules/nbxmpp/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://dev.gajim.org/gajim/python-nbxmpp";
+    changelog = "https://dev.gajim.org/gajim/python-nbxmpp/-/blob/master/ChangeLog";
     description = "Non-blocking Jabber/XMPP module";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ abbradar ];
