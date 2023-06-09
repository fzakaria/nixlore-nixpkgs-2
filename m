From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.etuples: 0.3.8 -> 0.3.9
Date: Fri, 09 Jun 2023 20:29:48 +0000
Message-ID: <236918.patch.63ea80b6da70@nixpkgs.nixlore.dev>
In-Reply-To: <236918@nixpkgs.nixlore.dev>
References: <236918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236918/commits/63ea80b6da70c6da2ca2c0747d638fd0e85e926f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/etuples/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/etuples/default.nix b/pkgs/development/python-modules/etuples/default.nix
index 2ad6c2a4ae6d..a7ff47f5755a 100644
--- a/pkgs/development/python-modules/etuples/default.nix
+++ b/pkgs/development/python-modules/etuples/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "etuples";
-  version = "0.3.8";
+  version = "0.3.9";
 
   src = fetchFromGitHub {
     owner = "pythological";
     repo = "etuples";
     rev = "refs/tags/v${version}";
-    hash = "sha256-wEgam2IoI3z75bN45/R9o+0JmL3g0YmtsuJ4TnZjhi8=";
+    hash = "sha256-dl+exar98PnqEiCNX+Ydllp7aohsAYrFtxb2Q1Lxx6Y=";
   };
 
   propagatedBuildInputs = [
