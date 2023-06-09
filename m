From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud25: 25.0.6 -> 25.0.7
Date: Fri, 09 Jun 2023 10:30:54 +0000
Message-ID: <236821.patch.d78f88200558@nixpkgs.nixlore.dev>
In-Reply-To: <236821@nixpkgs.nixlore.dev>
References: <236821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236821/commits/d78f88200558d61625abfc08541a765443d4ccf2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://nextcloud.com/changelog/#25-0-7
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 44b1083400f5..b227e47c7455 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -52,8 +52,8 @@ in {
   '';
 
   nextcloud25 = generic {
-    version = "25.0.6";
-    sha256 = "sha256-fYtO3CZ5oNpaIs+S+emMrxqYNlck0AC43fxdiomsjDg=";
+    version = "25.0.7";
+    sha256 = "sha256-LpAUcSXW1riFpW3PnAC774tKE1PNE6ypVRXZlnZvNF8=";
   };
 
   nextcloud26 = generic {
