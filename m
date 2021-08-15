From: "sebbel" <sebbel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] matomo: add sebbel as maintainer
Date: Sun, 15 Aug 2021 06:45:49 +0000
Message-ID: <134111.patch.4d3399c8f4e5@nixpkgs.nixlore.dev>
In-Reply-To: <134111@nixpkgs.nixlore.dev>
References: <134111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134111/commits/4d3399c8f4e53a403540ebfdff870ba8771a0cfc
X-GitHub-Login: sebbel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/matomo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index 7ee152955939..673b5bbc3b2d 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -102,7 +102,7 @@ let
           license = licenses.gpl3Plus;
           homepage = "https://matomo.org/";
           platforms = platforms.all;
-          maintainers = with maintainers; [ florianjacob kiwi ];
+          maintainers = with maintainers; [ florianjacob kiwi sebbel ];
         };
       };
 in
