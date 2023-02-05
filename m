From: "Benedikt Tissot" <benedikt.tissot@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallabag: fix source file for 2.5.3
Date: Sun, 05 Feb 2023 12:29:03 +0000
Message-ID: <214739.patch.e75d07ad8223@nixpkgs.nixlore.dev>
In-Reply-To: <214739@nixpkgs.nixlore.dev>
References: <214739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214739/commits/e75d07ad8223ae1c82dcf0dbe1ed886e6aafbf7f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this upstream issue https://github.com/wallabag/wallabag/issues/6269 where the wrong release file was created.

(cherry picked from commit 2692bb8570e09a255a2e81a6f2f911df9d6b9ef4)
---
 pkgs/servers/web-apps/wallabag/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/wallabag/default.nix b/pkgs/servers/web-apps/wallabag/default.nix
index a9a81119fc1c..fda8dda9891a 100644
--- a/pkgs/servers/web-apps/wallabag/default.nix
+++ b/pkgs/servers/web-apps/wallabag/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
       "https://static.wallabag.org/releases/wallabag-release-${version}.tar.gz"
       "https://github.com/wallabag/wallabag/releases/download/${version}/wallabag-${version}.tar.gz"
     ];
-    hash = "sha256-a30z9rdXcfc2eVuShEobgDWWHr9TfMwq9WwaWdrI3QU=";
+    hash = "sha256-3o5LFGPd4oFz3leKzCy7lIjQ3ELSLqZuIswptB7i24U=";
   };
 
   patches = [
