From: =?utf-8?q?Christian_H=C3=B6ppner?= <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/servers/jetbrains/youtrack.nix
Date: Mon, 10 May 2021 14:38:50 +0000
Message-ID: <122458.patch.8d89aa01d69c@nixpkgs.nixlore.dev>
In-Reply-To: <122458@nixpkgs.nixlore.dev>
References: <122458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122458/commits/8d89aa01d69c3b4bb0d5d2b879f98d437f7f508d
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/jetbrains/youtrack.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/jetbrains/youtrack.nix b/pkgs/servers/jetbrains/youtrack.nix
index 88fd5b64fa60..cba162fd2620 100644
--- a/pkgs/servers/jetbrains/youtrack.nix
+++ b/pkgs/servers/jetbrains/youtrack.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Issue tracking and project management tool for developers";
-    maintainers = with maintainers; teams.serokell.members;
+    maintainers = teams.serokell.members;
     # https://www.jetbrains.com/youtrack/buy/license.html
     license = licenses.unfree;
   };
