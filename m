From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailmanPackages.web.meta.homepage: add
Date: Sat, 26 Aug 2023 00:56:53 +0000
Message-ID: <251488.patch.56bfd4431bab@nixpkgs.nixlore.dev>
In-Reply-To: <251488@nixpkgs.nixlore.dev>
References: <251488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251488/commits/56bfd4431babce01ec8c68e37c5176f4710e88c7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the URL listed as "Project home" in the README.

(cherry picked from commit 7ca3513f3e86d1d08e7a4fc9c80d27a794d20605)
---
 pkgs/servers/mail/mailman/web.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
index 64489bc3e412e..02ab4f2a1451e 100644
--- a/pkgs/servers/mail/mailman/web.nix
+++ b/pkgs/servers/mail/mailman/web.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    homepage = "https://gitlab.com/mailman/mailman-web";
     description = "Django project for Mailman 3 web interface";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ qyliss m1cr0man ];
