From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pixelfed: remove outdated dist note
Date: Tue, 27 Jun 2023 07:55:54 +0000
Message-ID: <240065.patch.bff940a0c3ca@nixpkgs.nixlore.dev>
In-Reply-To: <240065@nixpkgs.nixlore.dev>
References: <240065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240065/commits/bff940a0c3cad0d8dc735f0be976b2b09e3b1fea
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 806a00221597ef48bc3cc52e28a89c7fc7406c94)
---
 pkgs/servers/web-apps/pixelfed/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/web-apps/pixelfed/default.nix b/pkgs/servers/web-apps/pixelfed/default.nix
index acf15e4ca83d..5b0da39f23db 100644
--- a/pkgs/servers/web-apps/pixelfed/default.nix
+++ b/pkgs/servers/web-apps/pixelfed/default.nix
@@ -30,7 +30,6 @@ in package.override rec {
   pname = "pixelfed";
   version = "0.11.8";
 
-  # GitHub distribution does not include vendored files
   src = fetchFromGitHub {
     owner = "pixelfed";
     repo = pname;
