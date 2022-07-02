From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.ics: 0.7 -> 0.7.1
Date: Sat, 02 Jul 2022 21:41:24 +0000
Message-ID: <179958.patch.48a396ceadd7@nixpkgs.nixlore.dev>
In-Reply-To: <179958@nixpkgs.nixlore.dev>
References: <179958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179958/commits/48a396ceadd77b9e6b82b80ad027b54819e7fb37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ics/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ics/default.nix b/pkgs/development/python-modules/ics/default.nix
index 34a36642976d..e9851d78cef1 100644
--- a/pkgs/development/python-modules/ics/default.nix
+++ b/pkgs/development/python-modules/ics/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "ics";
-  version = "0.7";
+  version = "0.7.1";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "ics-py";
     repo = "ics-py";
-    rev = "v${version}";
-    sha256 = "0rrdc9rcxc3ys6rml81b8m8qdlisk78a34bdib0wy65hlkmyyykn";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-scT8TKZb88HYFN8Y1rGgoJLfSxD0jjbvZYpXsCXw9uo=";
   };
 
   propagatedBuildInputs = [
