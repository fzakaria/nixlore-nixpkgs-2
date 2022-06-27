From: =?utf-8?q?Michal_Min=C3=A1=C5=99?= <mm@michojel.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megasync: 4.6.5.0 -> 4.6.7.0
Date: Mon, 27 Jun 2022 19:19:36 +0000
Message-ID: <179365.patch.433961e2b5f3@nixpkgs.nixlore.dev>
In-Reply-To: <179365@nixpkgs.nixlore.dev>
References: <179365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179365/commits/433961e2b5f32ee83732fbbe4764135ab339f0c4
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Michal Minář <mm@michojel.cz>
---
 pkgs/applications/misc/megasync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index 98622ae404ce..7f51f7d102eb 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -28,13 +28,13 @@
 }:
 mkDerivation rec {
   pname = "megasync";
-  version = "4.6.5.0";
+  version = "4.6.7.0";
 
   src = fetchFromGitHub {
     owner = "meganz";
     repo = "MEGAsync";
     rev = "v${version}_Linux";
-    sha256 = "sha256-2gsJmMnt0+4vknd2HgOtCYCjVWT7eD0WBimmtsFEhvY=";
+    sha256 = "sha256-vJSXvSTYEhxuG3KUQ+lBcppC8M70UnYlBLPHhYJSNOE=";
     fetchSubmodules = true;
   };
 
