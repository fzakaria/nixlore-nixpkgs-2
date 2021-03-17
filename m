From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolt: 0.24.1 -> 0.24.2
Date: Wed, 17 Mar 2021 10:53:57 +0000
Message-ID: <116610.patch.c1b553ccdc80@nixpkgs.nixlore.dev>
In-Reply-To: <116610@nixpkgs.nixlore.dev>
References: <116610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116610/commits/c1b553ccdc80a2634671783aeaceebac4129115e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/dolt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/dolt/default.nix b/pkgs/servers/sql/dolt/default.nix
index 7d9009f8c654..4dc3bd0fbfc0 100644
--- a/pkgs/servers/sql/dolt/default.nix
+++ b/pkgs/servers/sql/dolt/default.nix
@@ -2,18 +2,18 @@
 
 buildGoModule rec {
     pname = "dolt";
-    version = "0.24.1";
+    version = "0.24.2";
 
     src = fetchFromGitHub {
         owner = "liquidata-inc";
         repo = "dolt";
         rev = "v${version}";
-        sha256 = "sha256-z2F6ru2LNATiI4rSImbvwgxqKxuj8kwzjhwSbsPDBEs=";
+        sha256 = "sha256-G4sQvy9jD3WaYm+dAAsPP+berl6aolBtH9O1uWmLeMk=";
     };
 
     modRoot = "./go";
     subPackages = [ "cmd/dolt" "cmd/git-dolt" "cmd/git-dolt-smudge" ];
-  vendorSha256 = "sha256-JO2hGrKbt+5Eh7v7LCZrPBK84Q9gjquchlZ5MfMY3uY=";
+  vendorSha256 = "sha256-NPVMyHSKllMM3P4l0r3y9BMizMDHxs6EpFS0Tz0PzCw=";
 
   doCheck = false;
 
