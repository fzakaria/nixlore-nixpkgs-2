From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] page: 3.1.2 -> 3.2.0
Date: Fri, 11 Nov 2022 17:25:28 +0000
Message-ID: <200726.patch.29391e44ff05@nixpkgs.nixlore.dev>
In-Reply-To: <200726@nixpkgs.nixlore.dev>
References: <200726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200726/commits/29391e44ff05de3dbed5156563a6ed99d94deef2
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/page/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/page/default.nix b/pkgs/tools/misc/page/default.nix
index 7d574586a8a3..586d0de663e0 100644
--- a/pkgs/tools/misc/page/default.nix
+++ b/pkgs/tools/misc/page/default.nix
@@ -2,13 +2,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "page";
-  version = "3.1.2";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "I60R";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-e6GkvIojMfsIm4UxRyEvvNkZPGSmUnf9K/0ZISy8kj4=";
+    sha256 = "sha256-d7jCKQBODxH2tmHrwBYVP4kswgCKvPPjGgUipYtrnSw=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
     installShellCompletion --zsh $completions_dir/_page
   '';
 
-  cargoSha256 = "sha256-qyaHW4mbJXZ/iGQlIzmTo2dgPLC9JlPKBee+uAuW5PQ=";
+  cargoSha256 = "sha256-KncSLWnpsb69i/y7rITTQK2QridugEtw0BQSwZbO9ss=";
 
   meta = with lib; {
     description = "Use neovim as pager";
