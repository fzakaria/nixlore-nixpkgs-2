From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmbootstrap: 3.12.1 -> 3.13.0
Date: Sun, 13 Dec 2026 13:19:44 +0000
Message-ID: <601851.patch.46379c15db5b@nixpkgs.nixlore.dev>
In-Reply-To: <601851@nixpkgs.nixlore.dev>
References: <601851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601851/commits/46379c15db5b2dbcb99cb35fdfd65155aac6e7af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 929ae510553c8a4d0a972c81e7fa8b0f57ad777a)
---
 pkgs/by-name/pm/pmbootstrap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 17ff8029947b..7fde48cfd774 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pmbootstrap";
-  version = "3.12.1";
+  version = "3.13.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "nura";
     repo = "pmbootstrap";
     tag = version;
-    hash = "sha256-1esDcRY9CbdvgvAyy/X4HI2F4GG0P/ddbhuNtC3etcM=";
+    hash = "sha256-lo5M3clpgWVIraB5MPEPLkv7UMBeu+QZm40zP+mq3a4=";
     domain = "gitlab.nura.eco";
   };
 
