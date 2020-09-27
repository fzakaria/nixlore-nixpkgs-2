From: "Parasrah" <git@parasrah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-task: 2.8.1 -> 3.0.0
Date: Sun, 27 Sep 2020 17:53:11 +0000
Message-ID: <98959.patch.444b021983f1@nixpkgs.nixlore.dev>
In-Reply-To: <98959@nixpkgs.nixlore.dev>
References: <98959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98959/commits/444b021983f1576458693d00e1089e4dc7c9c20b
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-task/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
index c196f167ce0b..2d89bc3a88e3 100644
--- a/pkgs/development/tools/go-task/default.nix
+++ b/pkgs/development/tools/go-task/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "go-task";
-  version = "2.8.1";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = "task";
     rev = "v${version}";
-    sha256 = "1yf5s22q4hsxvgzrj4k6gbbq0whl5b9j12mbwimxaf53q535wy4q";
+    sha256 = "0n6iz7j7dj9xlvwinffzks74hxca5r1wf8hypialxq6v9rq64syj";
   };
 
   vendorSha256 = null;
