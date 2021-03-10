From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/version-management/git-and-tools/git/default.nix
Date: Wed, 10 Mar 2021 23:09:17 +0000
Message-ID: <115847.patch.2fc41e7e9ec2@nixpkgs.nixlore.dev>
In-Reply-To: <115847@nixpkgs.nixlore.dev>
References: <115847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115847/commits/2fc41e7e9ec2d622b5866509a675d7be62382cd4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Weiss <dev.primeos@gmail.com>
---
 .../version-management/git-and-tools/git/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index bad5c6e569db..7d84742ecaa9 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -311,7 +311,7 @@ stdenv.mkDerivation {
     # Tested to fail: 2.18.0
     disable_test t9902-completion "sourcing the completion script clears cached --options"
 
-    # flaky test which does fails when manually building
+    # Flaky tests:
     disable_test t5319-multi-pack-index
 
     ${lib.optionalString (!perlSupport) ''
