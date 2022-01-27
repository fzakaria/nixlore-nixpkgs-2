From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] teams: add myself as maintainer
Date: Thu, 27 Jan 2022 14:00:43 +0000
Message-ID: <157006.patch.52599971820c@nixpkgs.nixlore.dev>
In-Reply-To: <157006@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006/commits/52599971820c72aabc94029eee8a2ddea690f170
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/teams/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
index 98e4875b55ef..1c3902712fdb 100644
--- a/pkgs/applications/networking/instant-messengers/teams/default.nix
+++ b/pkgs/applications/networking/instant-messengers/teams/default.nix
@@ -28,7 +28,7 @@ let
     homepage = "https://teams.microsoft.com";
     downloadPage = "https://teams.microsoft.com/downloads";
     license = licenses.unfree;
-    maintainers = [ maintainers.liff ];
+    maintainers = with maintainers; [ liff tricktron ];
     platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
 
