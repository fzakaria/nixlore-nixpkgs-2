From: "Fredrik Bergroth" <fbergroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tessen: unstable-2022-08-04 -> 2.2.0
Date: Sat, 25 Mar 2023 22:21:22 +0000
Message-ID: <223147.patch.c484d7a51638@nixpkgs.nixlore.dev>
In-Reply-To: <223147@nixpkgs.nixlore.dev>
References: <223147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223147/commits/c484d7a51638c0fb3e3413f0a240b17e2725f890
X-GitHub-Login: fbergroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tessen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/tessen/default.nix b/pkgs/tools/security/tessen/default.nix
index 2374654da3ec..97a35414a22b 100644
--- a/pkgs/tools/security/tessen/default.nix
+++ b/pkgs/tools/security/tessen/default.nix
@@ -12,13 +12,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "tessen";
-  version = "unstable-2022-08-04";
+  version = "2.2.0";
 
   src = fetchFromSourcehut {
     owner = "~ayushnix";
     repo  = pname;
-    rev = "8758a09345f6eef24764de4a0efad737f12562c8";
-    sha256  = "sha256-U6obXpYzIprOJ+b3QiE+eDOq1s0DYiwM55qTga9/8TE=";
+    rev = "v${version}";
+    sha256  = "sha256-7hiH1il9vFkrld5wFU+jT7IuudKwigO7ggFuwVbkvYw=";
   };
 
   nativeBuildInputs = [ makeWrapper installShellFiles scdoc ];
