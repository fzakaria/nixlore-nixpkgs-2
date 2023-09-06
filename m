From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] browsr: 1.13.0 -> 1.14.0
Date: Wed, 06 Sep 2023 01:10:37 +0000
Message-ID: <253550.patch.4a806f75c33b@nixpkgs.nixlore.dev>
In-Reply-To: <253550@nixpkgs.nixlore.dev>
References: <253550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253550/commits/4a806f75c33b9efc292dc8f9c93d77cc4ec0ba8e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/juftin/browsr/compare/v1.13.0...v1.14.0

Changelog: https://github.com/juftin/browsr/releases/tag/v1.14.0
---
 pkgs/applications/file-managers/browsr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/file-managers/browsr/default.nix b/pkgs/applications/file-managers/browsr/default.nix
index 1065940c916f7..10f3c4628ba17 100644
--- a/pkgs/applications/file-managers/browsr/default.nix
+++ b/pkgs/applications/file-managers/browsr/default.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "browsr";
-  version = "1.13.0";
+  version = "1.14.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "juftin";
     repo = "browsr";
     rev = "v${version}";
-    hash = "sha256-vYb4XWBdQ4HJzICXNiBXit4aVgjYA9SCX15MppVtTS8=";
+    hash = "sha256-H81D8VjAdQ81Pg9bsqmzm1BAyPsE75gTs4KcHrNAKxg=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
