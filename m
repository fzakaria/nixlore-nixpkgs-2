From: "Christian Kauhaus" <christian@kauhaus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulnix: 1.9.6 -> 1.10.0
Date: Sat, 17 Jul 2021 11:38:42 +0000
Message-ID: <130446.patch.eaabfecab3f9@nixpkgs.nixlore.dev>
In-Reply-To: <130446@nixpkgs.nixlore.dev>
References: <130446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130446/commits/eaabfecab3f9fb9bc5c2bfebf54b993e221be6b2
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vulnix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
index a7ce0fb4b6e4..d49c1e925dc1 100644
--- a/pkgs/tools/security/vulnix/default.nix
+++ b/pkgs/tools/security/vulnix/default.nix
@@ -6,11 +6,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "vulnix";
-  version = "1.9.6";
+  version = "1.10.0";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "0anyxmqgn4kx102l3qjhh1f2b0cg7mnlapfhriyjw0zyy5gyqvng";
+    sha256 = "1d5mqpc4g1wkqcwxp8m9k130i3ii3q7n1n4b1fyb5wijidmyn3xv";
   };
 
   outputs = [ "out" "doc" "man" ];
