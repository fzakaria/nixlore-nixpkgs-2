From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] trufflehog: 3.51.0 -> 3.52.0
Date: Fri, 18 Aug 2023 06:57:55 +0000
Message-ID: <249886.patch.8104447c15c4@nixpkgs.nixlore.dev>
In-Reply-To: <249886@nixpkgs.nixlore.dev>
References: <249886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249886/commits/8104447c15c488af758eded5587f1b4d671cb293
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufflesecurity/trufflehog/compare/refs/tags/v3.51.0...3.52.0

Changelog: https://github.com/trufflesecurity/trufflehog/releases/tag/v3.52.0
---
 pkgs/tools/security/trufflehog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/trufflehog/default.nix b/pkgs/tools/security/trufflehog/default.nix
index 6f5e8fb0739a..56865d52dd5e 100644
--- a/pkgs/tools/security/trufflehog/default.nix
+++ b/pkgs/tools/security/trufflehog/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "trufflehog";
-  version = "3.51.0";
+  version = "3.52.0";
 
   src = fetchFromGitHub {
     owner = "trufflesecurity";
     repo = "trufflehog";
     rev = "refs/tags/v${version}";
-    hash = "sha256-RJ7yq0roCHvcLyLE3ec+SM+VD2xJrEnFb36c95yGeAs=";
+    hash = "sha256-PFTahnVzuqYTDnkxx6FbrT3hmQQY2lDXAhV4hnz0dK4=";
   };
 
   vendorHash = "sha256-RHNt9GxqWb4EDKg5of5s88iUmJPI2w7i5hPoCFMmnew=";
