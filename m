From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.yt-dlp-ejs: 0.8.0 -> 0.9.0
Date: Mon, 14 Dec 2026 02:32:35 +0000
Message-ID: <602157.patch.bfc9a2ddc981@nixpkgs.nixlore.dev>
In-Reply-To: <602157@nixpkgs.nixlore.dev>
References: <602157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602157/commits/bfc9a2ddc981211c4a905c7403150108eece914d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yt-dlp/ejs/releases/tag/0.9.0
Diff: https://github.com/yt-dlp/ejs/compare/0.8.0...0.9.0
(cherry picked from commit 9ec36fda2d62348f8150b9856b30fb38f2318d21)
---
 pkgs/development/python-modules/yt-dlp-ejs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/yt-dlp-ejs/default.nix b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
index f117a988b1db..9cabe5c2d6fa 100644
--- a/pkgs/development/python-modules/yt-dlp-ejs/default.nix
+++ b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
@@ -14,14 +14,14 @@ let
 in
 buildPythonPackage rec {
   pname = "yt-dlp-ejs";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "ejs";
     tag = version;
-    hash = "sha256-+tOA9sPk0BGJHFQCoAC8y5Bz3UcjgIPDQ8WDPkRlW5k=";
+    hash = "sha256-FcPmzfDM+mkxAxY4+MsMjgelQdb33z81351pNeBFKaM=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -32,7 +32,7 @@ buildPythonPackage rec {
       pnpm
       ;
     fetcherVersion = 3;
-    hash = "sha256-4qMOAl9Dbe1oYSRIeP7oPcV/+P8NLdIYvSNxaz0h+Z0=";
+    hash = "sha256-95++ahL7kOLuD79jwYy4Qs7K2Ai8OCqib/0ZzN2c4+c=";
   };
 
   build-system = [
