From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trufflehog: 3.28.1 -> 3.28.2
Date: Mon, 27 Feb 2023 23:04:16 +0000
Message-ID: <218699.patch.a46074d1acc3@nixpkgs.nixlore.dev>
In-Reply-To: <218699@nixpkgs.nixlore.dev>
References: <218699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218699/commits/a46074d1acc319fc8ad0f269af0db751a1bd56ad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufflesecurity/trufflehog/compare/refs/tags/v3.28.1...v3.28.2

Changelog: https://github.com/trufflesecurity/trufflehog/releases/tag/v3.28.2
---
 pkgs/tools/security/trufflehog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/trufflehog/default.nix b/pkgs/tools/security/trufflehog/default.nix
index 35166f50ffb4..b87ef179981f 100644
--- a/pkgs/tools/security/trufflehog/default.nix
+++ b/pkgs/tools/security/trufflehog/default.nix
@@ -5,7 +5,7 @@
 
 buildGoModule rec {
   pname = "trufflehog";
-  version = "3.28.1";
+  version = "3.28.2";
 
   src = fetchFromGitHub {
     owner = "trufflesecurity";
