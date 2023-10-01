From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poethepoet: 0.23.0 -> 0.24.0
Date: Sun, 01 Oct 2023 13:28:09 +0000
Message-ID: <258400.patch.b6ef70c692c2@nixpkgs.nixlore.dev>
In-Reply-To: <258400@nixpkgs.nixlore.dev>
References: <258400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258400/commits/b6ef70c692c2faee7c83038ca661a09d60175083
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nat-n/poethepoet/compare/v0.23.0...v0.24.0

Changelog: https://github.com/nat-n/poethepoet/releases/tag/v0.24.0
---
 pkgs/by-name/po/poethepoet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poethepoet/package.nix b/pkgs/by-name/po/poethepoet/package.nix
index b121cddf64e2..7505fb4531d5 100644
--- a/pkgs/by-name/po/poethepoet/package.nix
+++ b/pkgs/by-name/po/poethepoet/package.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "poethepoet";
-  version = "0.23.0";
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nat-n";
     repo = "poethepoet";
     rev = "v${version}";
-    hash = "sha256-bT+lRPqR7mxfZSlOyhqCkpBE0etiLh0wkg62nyK751Q=";
+    hash = "sha256-fW457R8DvkHdgNcPatEf1nJNjMYTmliiRHrYyAAoZuo=";
   };
 
   nativeBuildInputs = [
