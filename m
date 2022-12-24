From: "Helmi Nour" <Helmiinour@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Update pkgs/servers/xteve/default.nix
Date: Sat, 24 Dec 2022 03:21:44 +0000
Message-ID: <207509.patch.bd836d9badaf@nixpkgs.nixlore.dev>
In-Reply-To: <207509@nixpkgs.nixlore.dev>
References: <207509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207509/commits/bd836d9badaf8bbb5c76a337df70e3f8b8d85e2e
X-GitHub-Login: NRHelmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/servers/xteve/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/xteve/default.nix b/pkgs/servers/xteve/default.nix
index 5288181d942b..a65d37538972 100644
--- a/pkgs/servers/xteve/default.nix
+++ b/pkgs/servers/xteve/default.nix
@@ -17,6 +17,6 @@ buildGoModule rec {
     description = "M3U Proxy for Plex DVR and Emby Live TV";
     homepage = "https://github.com/xteve-project/xTeVe";
     license = licenses.mit;
-    maintainers = with maintainers; [ nrhelmi AndersonTorres ];
+    maintainers = with maintainers; [ nrhelmi ];
   };
 }
