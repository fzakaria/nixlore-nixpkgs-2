From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] kristall: add license
Date: Sat, 27 Jun 2020 10:43:37 +0000
Message-ID: <91661.patch.7c883bce76b4@nixpkgs.nixlore.dev>
In-Reply-To: <91661@nixpkgs.nixlore.dev>
References: <91661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91661/commits/7c883bce76b46fa95f56b907455c86022243d754
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/kristall/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/kristall/default.nix b/pkgs/applications/networking/browsers/kristall/default.nix
index c9b15b6d4fc8..4028f8622c3c 100644
--- a/pkgs/applications/networking/browsers/kristall/default.nix
+++ b/pkgs/applications/networking/browsers/kristall/default.nix
@@ -25,6 +25,7 @@ mkDerivation rec {
         "Graphical small-internet client, supports gemini, http, https, gopher, finger";
       homepage = "https://random-projects.net/projects/kristall.gemini";
       maintainers = with maintainers; [ ehmry ];
+      license = licenses.gpl3;
       inherit (qtmultimedia.meta) platforms;
     };
 }
