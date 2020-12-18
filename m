From: "Jeff Labonte" <grimsleepless@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lutris: add jefflabonte as maintainer
Date: Fri, 18 Dec 2020 03:31:23 +0000
Message-ID: <107130.patch.9ee01ce8c164@nixpkgs.nixlore.dev>
In-Reply-To: <107130@nixpkgs.nixlore.dev>
References: <107130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107130/commits/9ee01ce8c164154b2cd889715359ab6d969be2a3
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 586879128140..d2c3c8b7319f 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -114,7 +114,7 @@ in buildPythonApplication rec {
     homepage = "https://lutris.net";
     description = "Open Source gaming platform for GNU/Linux";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ chiiruno ];
+    maintainers = with maintainers; [ chiiruno jefflabonte ];
     platforms = platforms.linux;
   };
 }
