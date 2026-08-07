From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] mdbook-man: fix version date
Date: Fri, 07 Aug 2026 01:27:05 +0000
Message-ID: <550063.patch.2f851b10f71e@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/2f851b10f71ef9d0e4cd39d720d65e73e5a0c337
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vv9k/mdbook-man/commit/b9537dfbb241d7456835ed7e9d27ab8c8184e5f6 was made at 2022-10-06
---
 pkgs/by-name/md/mdbook-man/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdbook-man/package.nix b/pkgs/by-name/md/mdbook-man/package.nix
index 79e310673495..e65617deefa0 100644
--- a/pkgs/by-name/md/mdbook-man/package.nix
+++ b/pkgs/by-name/md/mdbook-man/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "mdbook-man";
-  version = "0-unstable-2022-11-05";
+  version = "0-unstable-2022-10-06";
 
   src = fetchFromGitHub {
     owner = "vv9k";
