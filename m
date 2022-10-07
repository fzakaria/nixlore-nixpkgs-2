From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/geckodriver/default.nix
Date: Fri, 07 Oct 2022 00:19:01 +0000
Message-ID: <194839.patch.43ceb4d1be85@nixpkgs.nixlore.dev>
In-Reply-To: <194839@nixpkgs.nixlore.dev>
References: <194839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194839/commits/43ceb4d1be855e598a7df7da673b6b52cf1852ca
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/development/tools/geckodriver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
index 9f83c5fd7ff1..ba290ce88644 100644
--- a/pkgs/development/tools/geckodriver/default.nix
+++ b/pkgs/development/tools/geckodriver/default.nix
@@ -6,7 +6,7 @@
 , libiconv
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage rec {
   version = "0.31.0";
   pname = "geckodriver";
 
