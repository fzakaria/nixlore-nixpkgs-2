From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperless-ngx: 1.14.0 -> 1.14.2
Date: Fri, 28 Apr 2023 13:29:53 +0000
Message-ID: <228733.patch.a29105187b69@nixpkgs.nixlore.dev>
In-Reply-To: <228733@nixpkgs.nixlore.dev>
References: <228733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228733/commits/a29105187b69eb369bfc912523e99c581de93edc
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various smaller fixes of bugs introduced around the new permissions
feature. Exhaustive lists are available at
https://github.com/paperless-ngx/paperless-ngx/releases/tag/v1.14.1
https://github.com/paperless-ngx/paperless-ngx/releases/tag/v1.14.2
---
 pkgs/applications/office/paperless-ngx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index f836627bb5e1..1eab6d808656 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -17,13 +17,13 @@
 }:
 
 let
-  version = "1.14.0";
+  version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     rev = "refs/tags/v${version}";
-    hash = "sha256-O1Miy0GV34YbE1UrLUWZsatpWyfzFLGvX6fQUJnwbuE=";
+    hash = "sha256-QpSp+8gsFApp4i4PajAQHHYZgwej/gusAw4J3Zetk4M=";
   };
 
   # Use specific package versions required by paperless-ngx
