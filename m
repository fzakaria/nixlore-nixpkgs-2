From: "Joel" <joel@joel.tokyo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rich-cli: 1.5.1 -> 1.6.0
Date: Mon, 11 Apr 2022 05:25:19 +0000
Message-ID: <168230.patch.eb57464929f1@nixpkgs.nixlore.dev>
In-Reply-To: <168230@nixpkgs.nixlore.dev>
References: <168230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168230/commits/eb57464929f1fbfddcb1ff350ce2f0733e4ffa73
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/rich-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/rich-cli/default.nix b/pkgs/misc/rich-cli/default.nix
index e2970bd30bae..b68d8a66190e 100644
--- a/pkgs/misc/rich-cli/default.nix
+++ b/pkgs/misc/rich-cli/default.nix
@@ -2,11 +2,11 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "rich-cli";
-  version = "1.5.1";
+  version = "1.6.0";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "18qpdaw4drkwq71xikngwaarkjxhfc0nrb1zm36rw31b8dz0ij2k";
+    sha256 = "0d7rny0la114xp7nfk0qiy25z0ii4515xkqfyampqxrzzfa3iviw";
   };
 
   format = "pyproject";
