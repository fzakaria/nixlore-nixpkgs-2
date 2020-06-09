From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shards: 0.10.0 -> 0.11.0
Date: Tue, 09 Jun 2020 01:46:51 +0000
Message-ID: <89863.patch.d09ddbeb2fbe@nixpkgs.nixlore.dev>
In-Reply-To: <89863@nixpkgs.nixlore.dev>
References: <89863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89863/commits/d09ddbeb2fbe20be78e803af0f18b558ba76e274
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/shards/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
index 53bc057fc131..9ab1b9033203 100644
--- a/pkgs/development/tools/build-managers/shards/default.nix
+++ b/pkgs/development/tools/build-managers/shards/default.nix
@@ -2,13 +2,13 @@
 
 crystal.buildCrystalPackage rec {
   pname = "shards";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "crystal-lang";
     repo = "shards";
     rev = "v${version}";
-    sha256 = "1bjy3hcdqq8769bx73f3pwn26rnkj23dngyfbw4iv32bw23x1d49";
+    sha256 = "0wrmwrqp24cg0937mhhbjq862vddb78lxg8a3zpbiyj24bk5j5a2";
   };
 
   # we cannot use `make` here as it would introduce a dependency on itself
