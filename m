From: "rbangert" <rbangert@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dooit: 1.0.1 -> 2.0.0
Date: Mon, 11 Sep 2023 22:45:41 +0000
Message-ID: <254636.patch.2908fd4acfc4@nixpkgs.nixlore.dev>
In-Reply-To: <254636@nixpkgs.nixlore.dev>
References: <254636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254636/commits/2908fd4acfc4783f365524803b70520038305736
X-GitHub-Login: rbangert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kraanzu/dooit/compare/v1.0.1...v2.0.0

Changelog: https://github.com/kraanzu/dooit/releases/tag/v2.0.0
---
 pkgs/tools/misc/dooit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/dooit/default.nix b/pkgs/tools/misc/dooit/default.nix
index 6610c13b6a74..187fe556a782 100644
--- a/pkgs/tools/misc/dooit/default.nix
+++ b/pkgs/tools/misc/dooit/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "dooit";
-  version = "1.0.1";
+  version = "2.0.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "kraanzu";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-7a6xoqbAmnGVUVppQTSo4hH44XFCqBnF7xO7sOVySY0=";
+    hash = "sha256-4D8X+VtESII1c2b7r6BeCbeULW25uki3y4TcNER/zZU=";
   };
 
   # Required versions not available
