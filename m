From: "ZJ van de Weg" <git@zjvandeweg.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: Update homepage URL
Date: Fri, 29 Oct 2021 09:11:30 +0000
Message-ID: <143614.patch.e0ee3a830ca9@nixpkgs.nixlore.dev>
In-Reply-To: <143614@nixpkgs.nixlore.dev>
References: <143614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143614/commits/e0ee3a830ca9a1b1d8419ac92615d4bd530c3779
X-GitHub-Login: ZJvandeWeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The URL was updated by the upstream project and the redirect wasn't
working on my browser. This change updates it to fix it.
---
 pkgs/tools/backup/duplicity/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
index cbbd86e01675..232108d8e9f2 100644
--- a/pkgs/tools/backup/duplicity/default.nix
+++ b/pkgs/tools/backup/duplicity/default.nix
@@ -138,7 +138,7 @@ pythonPackages.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Encrypted bandwidth-efficient backup using the rsync algorithm";
-    homepage = "https://www.nongnu.org/duplicity";
+    homepage = "https://duplicity.gitlab.io/duplicity-web/";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
   };
