From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] spectral-language-server: fix version date
Date: Fri, 07 Aug 2026 01:27:01 +0000
Message-ID: <550063.patch.a7d32ef22cd8@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/a7d32ef22cd800827f3dfc3c61b828e89267af47
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/luizcorreia/spectral-language-server/commit/c9a7752b08e6bba937ef4f5435902afd41b6957f was made at 2023-07-06
---
 pkgs/by-name/sp/spectral-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
index 059177ba9e35..b6da11c475dc 100644
--- a/pkgs/by-name/sp/spectral-language-server/package.nix
+++ b/pkgs/by-name/sp/spectral-language-server/package.nix
@@ -64,7 +64,7 @@ let
 in
 buildNpmPackage {
   pname = "spectral-language-server";
-  version = "1.0.8-unstable-2023-06-06";
+  version = "1.0.8-unstable-2023-07-06";
 
   src = fetchFromGitHub {
     owner = "luizcorreia";
