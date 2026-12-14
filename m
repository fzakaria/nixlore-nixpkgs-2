From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datacache: 1.40.2 -> 1.42.3
Date: Mon, 14 Dec 2026 01:05:46 +0000
Message-ID: <602145.patch.9297ae368cf6@nixpkgs.nixlore.dev>
In-Reply-To: <602145@nixpkgs.nixlore.dev>
References: <602145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602145/commits/9297ae368cf61a5302312948bce045d65a0623bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datacache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datacache/default.nix b/pkgs/development/python-modules/datacache/default.nix
index 9488ddd81482..cbfb31d6e140 100644
--- a/pkgs/development/python-modules/datacache/default.nix
+++ b/pkgs/development/python-modules/datacache/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datacache";
-  version = "1.40.2";
+  version = "1.42.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "datacache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1WR+Cy/h9O7jqaYxQ9szXfKxMEZtS6L/b0h+mePt62A=";
+    hash = "sha256-Hk3N4pM/1cTczvi9ynIs3rZgFHwz0gIwXx8kZOy5Ah4=";
   };
 
   build-system = [
