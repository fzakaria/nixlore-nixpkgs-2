From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pip-audit: 2.4.10 -> 2.4.11
Date: Thu, 29 Dec 2022 14:55:16 +0000
Message-ID: <208240.patch.61c4b90a5029@nixpkgs.nixlore.dev>
In-Reply-To: <208240@nixpkgs.nixlore.dev>
References: <208240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208240/commits/61c4b90a5029828e2b9e16358b300f8e1476d108
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trailofbits/pip-audit/compare/refs/tags/v2.4.10...v2.4.11

Changelog: https://github.com/pypa/pip-audit/releases/tag/v2.4.11
---
 pkgs/development/tools/pip-audit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pip-audit/default.nix b/pkgs/development/tools/pip-audit/default.nix
index 7c784209075d..8adc26686d0d 100644
--- a/pkgs/development/tools/pip-audit/default.nix
+++ b/pkgs/development/tools/pip-audit/default.nix
@@ -25,14 +25,14 @@ with py.pkgs;
 
 buildPythonApplication rec {
   pname = "pip-audit";
-  version = "2.4.10";
+  version = "2.4.11";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "trailofbits";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-/NkV5KNjJfzLhAJEjePHOXqaGIwRJrD0ewe/vpFEYts=";
+    hash = "sha256-gfqxrEp+8Jmh32wjmBh0laQvEqja7kZqkqf2l2ztVyk=";
   };
 
   nativeBuildInputs = [
