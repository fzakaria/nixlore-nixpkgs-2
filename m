From: "tengkuizdihar" <tengkuizdihar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump version without sha first
Date: Mon, 06 Feb 2023 12:02:26 +0000
Message-ID: <214920.patch.417f759db703@nixpkgs.nixlore.dev>
In-Reply-To: <214920@nixpkgs.nixlore.dev>
References: <214920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214920/commits/417f759db7035ac21a44c83111a89aebd373324e
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index 7f51f7d102eb..cde0dacbc89b 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -28,12 +28,12 @@
 }:
 mkDerivation rec {
   pname = "megasync";
-  version = "4.6.7.0";
+  version = "4.8.7.0_Win";
 
   src = fetchFromGitHub {
     owner = "meganz";
     repo = "MEGAsync";
-    rev = "v${version}_Linux";
+    rev = "v${version}";
     sha256 = "sha256-vJSXvSTYEhxuG3KUQ+lBcppC8M70UnYlBLPHhYJSNOE=";
     fetchSubmodules = true;
   };
