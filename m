From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twitchapi: 4.6.0 -> 4.6.1
Date: Sun, 13 Dec 2026 09:49:27 +0000
Message-ID: <601762.patch.649f279e8fb1@nixpkgs.nixlore.dev>
In-Reply-To: <601762@nixpkgs.nixlore.dev>
References: <601762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601762/commits/649f279e8fb10dc96b906719a43a947f4ed13def
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twitchapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/twitchapi/default.nix b/pkgs/development/python-modules/twitchapi/default.nix
index cf2dc0f425d8..4c5cf87453ea 100644
--- a/pkgs/development/python-modules/twitchapi/default.nix
+++ b/pkgs/development/python-modules/twitchapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "twitchapi";
-  version = "4.6.0";
+  version = "4.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teekeks";
     repo = "pyTwitchAPI";
     tag = "v${version}";
-    hash = "sha256-eEy78zVctQsC+hFyrBQEmVfK02bf24IyuibUVSWJWU0=";
+    hash = "sha256-LXNfw309hKjLDgp6i7B58t/m5voYQ4pDMMLwWsIxYeQ=";
   };
 
   postPatch = ''
