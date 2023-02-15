From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khoj: 0.2.5 -> 0.2.6
Date: Wed, 15 Feb 2023 20:51:51 +0000
Message-ID: <216524.patch.c5ff9f89c6cf@nixpkgs.nixlore.dev>
In-Reply-To: <216524@nixpkgs.nixlore.dev>
References: <216524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216524/commits/c5ff9f89c6cf50ccf4f08113585709a522b14eea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/khoj/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/search/khoj/default.nix b/pkgs/servers/search/khoj/default.nix
index db20f0e920cf..b49be53ec207 100644
--- a/pkgs/servers/search/khoj/default.nix
+++ b/pkgs/servers/search/khoj/default.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "khoj";
-  version = "0.2.5";
+  version = "0.2.6";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "debanjum";
     repo = "khoj";
-    rev = version;
-    hash = "sha256-cylZNRyHMFJiBjlEtKMpRjRjwQyb7pgOjMtxFhKFU4k=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-QcxP+USj7vlLKPno2mV53nFonZM38VzL8D4zY6d8y3k=";
   };
 
   propagatedBuildInputs = with python3Packages; [
