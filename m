From: "wingdeans" <66850754+wingdeans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/web-ext/default.nix
Date: Tue, 19 Sep 2023 20:01:16 +0000
Message-ID: <256175.patch.9106a37f45bf@nixpkgs.nixlore.dev>
In-Reply-To: <256175@nixpkgs.nixlore.dev>
References: <256175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256175/commits/9106a37f45bf0935b4084e6a5abd013e9f4af611
X-GitHub-Login: wingdeans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: kirillrdy <kirillrdy@gmail.com>
---
 pkgs/development/tools/web-ext/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/web-ext/default.nix b/pkgs/development/tools/web-ext/default.nix
index 57d34cfa750f..9bdf85f03464 100644
--- a/pkgs/development/tools/web-ext/default.nix
+++ b/pkgs/development/tools/web-ext/default.nix
@@ -17,7 +17,7 @@ buildNpmPackage rec {
   npmDepsHash = "sha256-KPBKUjCxva11w/E+Qhlx+1vikpCL7Hr9MiKenYHEVSU=";
 
   # web-ext defaults to development builds:
-  #   https://github.com/mozilla/web-ext/blob/master/CONTRIBUTING.md#build-web-ext
+  # https://github.com/mozilla/web-ext/blob/master/CONTRIBUTING.md#build-web-ext
   # Install dependencies with NODE_ENV=dev but build with NODE_ENV=production
   preBuild = ''
     export NODE_ENV=production
