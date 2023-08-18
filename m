From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] trufflehog: 3.49.0 -> 3.50.0
Date: Fri, 18 Aug 2023 06:57:53 +0000
Message-ID: <249886.patch.7849e3cbf9b6@nixpkgs.nixlore.dev>
In-Reply-To: <249886@nixpkgs.nixlore.dev>
References: <249886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249886/commits/7849e3cbf9b6720a4c084d89d0a27d6293ca90b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufflesecurity/trufflehog/compare/refs/tags/v3.49.0...3.50.0

Changelog: https://github.com/trufflesecurity/trufflehog/releases/tag/v3.50.0
---
 pkgs/tools/security/trufflehog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/trufflehog/default.nix b/pkgs/tools/security/trufflehog/default.nix
index 08b9c9efc473..5d2155c82233 100644
--- a/pkgs/tools/security/trufflehog/default.nix
+++ b/pkgs/tools/security/trufflehog/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "trufflehog";
-  version = "3.49.0";
+  version = "3.50.0";
 
   src = fetchFromGitHub {
     owner = "trufflesecurity";
     repo = "trufflehog";
     rev = "refs/tags/v${version}";
-    hash = "sha256-IJFsEfWNstbawqnWa3E/7DVgEishOtM0AAGc5lqPVOU=";
+    hash = "sha256-vMNRXFUhBN83LxPdJAyDVZgDqMo7mS+1k6CAyjIxeuo=";
   };
 
   vendorHash = "sha256-RHNt9GxqWb4EDKg5of5s88iUmJPI2w7i5hPoCFMmnew=";
