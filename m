From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neo4j: Use jre8 -> jre8_headless
Date: Tue, 13 Jul 2021 16:26:55 +0000
Message-ID: <130114.patch.2ed8c5f4a901@nixpkgs.nixlore.dev>
In-Reply-To: <130114@nixpkgs.nixlore.dev>
References: <130114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130114/commits/2ed8c5f4a901c80e0cbf8f930f37022a02be608a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bde6bda1b83..f0aeb9dda9c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19912,7 +19912,7 @@ in
   check_systemd = callPackage ../servers/monitoring/nagios/plugins/check_systemd.nix { };
 
   neo4j = callPackage ../servers/nosql/neo4j {
-    jre = jre8;
+    jre = jre8_headless;
   };
 
   neo4j-desktop = callPackage ../applications/misc/neo4j-desktop { };
