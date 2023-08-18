From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] trufflehog: 3.50.0 -> 3.51.0
Date: Fri, 18 Aug 2023 06:57:54 +0000
Message-ID: <249886.patch.fb1b76d47e93@nixpkgs.nixlore.dev>
In-Reply-To: <249886@nixpkgs.nixlore.dev>
References: <249886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249886/commits/fb1b76d47e93e1655d84c9c86f87353b47a98463
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufflesecurity/trufflehog/compare/refs/tags/v3.50.0...3.51.0

Changelog: https://github.com/trufflesecurity/trufflehog/releases/tag/v3.51.0
---
 pkgs/tools/security/trufflehog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/trufflehog/default.nix b/pkgs/tools/security/trufflehog/default.nix
index 5d2155c82233..6f5e8fb0739a 100644
--- a/pkgs/tools/security/trufflehog/default.nix
+++ b/pkgs/tools/security/trufflehog/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "trufflehog";
-  version = "3.50.0";
+  version = "3.51.0";
 
   src = fetchFromGitHub {
     owner = "trufflesecurity";
     repo = "trufflehog";
     rev = "refs/tags/v${version}";
-    hash = "sha256-vMNRXFUhBN83LxPdJAyDVZgDqMo7mS+1k6CAyjIxeuo=";
+    hash = "sha256-RJ7yq0roCHvcLyLE3ec+SM+VD2xJrEnFb36c95yGeAs=";
   };
 
   vendorHash = "sha256-RHNt9GxqWb4EDKg5of5s88iUmJPI2w7i5hPoCFMmnew=";
