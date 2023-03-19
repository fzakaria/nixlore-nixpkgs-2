From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssm-session-manager-plugin: 1.2.398.0 -> 1.2.463.0
Date: Sun, 19 Mar 2023 10:21:36 +0000
Message-ID: <221995.patch.2ed89e14db64@nixpkgs.nixlore.dev>
In-Reply-To: <221995@nixpkgs.nixlore.dev>
References: <221995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221995/commits/2ed89e14db64ee154a6944cb41accbea87ca8167
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/ssm-session-manager-plugin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
index 93040240a1e3..a137fd5c70bb 100644
--- a/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
+++ b/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix
@@ -6,7 +6,7 @@
 
 buildGo120Package rec {
   pname = "ssm-session-manager-plugin";
-  version = "1.2.398.0";
+  version = "1.2.463.0";
 
   goPackagePath = "github.com/aws/session-manager-plugin";
 
@@ -14,7 +14,7 @@ buildGo120Package rec {
     owner = "aws";
     repo = "session-manager-plugin";
     rev = version;
-    sha256 = "ufNnr/sxOHUDUsGXwxp1yloVAI6DMtuEdjcQZ2XaHRg=";
+    sha256 = "sha256-0n7/3CAPf+ioSE041Zik9xeHt5qtrdHotJjBWhizExo=";
   };
 
   postPatch = ''
