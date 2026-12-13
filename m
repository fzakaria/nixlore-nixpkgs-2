From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-editor: 31.11.0 -> 31.12.0
Date: Sun, 13 Dec 2026 22:42:14 +0000
Message-ID: <602100.patch.418971118be8@nixpkgs.nixlore.dev>
In-Reply-To: <602100@nixpkgs.nixlore.dev>
References: <602100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602100/commits/418971118be85e94ddef487e33d6897c59e089a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
index 74be7ca1fadf..0d167954fe0f 100644
--- a/pkgs/by-name/au/auto-editor/package.nix
+++ b/pkgs/by-name/au/auto-editor/package.nix
@@ -20,13 +20,13 @@
 
 buildNimPackage rec {
   pname = "auto-editor";
-  version = "31.11.0";
+  version = "31.12.0";
 
   src = fetchFromGitHub {
     owner = "WyattBlue";
     repo = "auto-editor";
     tag = version;
-    hash = "sha256-HNJ7yvM9RjOFwDgmGgzxPXq76KeQXNMUnjvYytF8uhA=";
+    hash = "sha256-Su1b6Jb1AWQtE3Rb6neeUdL2Eq7K6kyqxINtqZIp7Rg=";
   };
 
   lockFile = ./lock.json;
