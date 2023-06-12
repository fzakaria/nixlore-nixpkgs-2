From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud25: 25.0.6 -> 25.0.7
Date: Mon, 12 Jun 2023 15:54:18 +0000
Message-ID: <237382.patch.7bfee5cb1e25@nixpkgs.nixlore.dev>
In-Reply-To: <237382@nixpkgs.nixlore.dev>
References: <237382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237382/commits/7bfee5cb1e25679723174d30b89081c9f9423846
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://nextcloud.com/changelog/#25-0-7
(cherry picked from commit d78f88200558d61625abfc08541a765443d4ccf2)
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
