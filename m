From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.aria2p: 0.7.0 -> 0.9.1
Date: Fri, 16 Oct 2020 11:38:28 +0000
Message-ID: <100715.patch.1ccea4f8a0d9@nixpkgs.nixlore.dev>
In-Reply-To: <100715@nixpkgs.nixlore.dev>
References: <100715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100715/commits/1ccea4f8a0d9e5f095c69bbc2837a58828c4310e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aria2p/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
index 9126969c22da..a7d8221d78ef 100644
--- a/pkgs/development/python-modules/aria2p/default.nix
+++ b/pkgs/development/python-modules/aria2p/default.nix
@@ -5,7 +5,7 @@
 
 buildPythonPackage rec {
   pname = "aria2p";
-  version = "0.7.0";
+  version = "0.9.1";
   format = "pyproject";
   disabled = pythonOlder "3.6";
 
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     owner = "pawamoy";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1inak3y2win58zbzykfzy6xp00f276sqsz69h2nfsd93mpr74wf6";
+    sha256 = "1s4kad6jnfz9p64gkqclkfq2x2bn8dbc0hyr86d1545bgn7pz672";
   };
 
   nativeBuildInputs = [ poetry ];
