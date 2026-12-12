From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weaviate: 1.41.0 -> 1.41.3
Date: Sat, 12 Dec 2026 22:09:41 +0000
Message-ID: <601548.patch.9956b8e25fd3@nixpkgs.nixlore.dev>
In-Reply-To: <601548@nixpkgs.nixlore.dev>
References: <601548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601548/commits/9956b8e25fd31bab18a89f5a560d792f433ce9ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212220941.rDoZRs6gv26rGVfgHwxBy8C0eEovkEsq8EKQ9aYQQj4@z>

---
 pkgs/by-name/we/weaviate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/weaviate/package.nix b/pkgs/by-name/we/weaviate/package.nix
index a96dbe24559c..9b0468625f45 100644
--- a/pkgs/by-name/we/weaviate/package.nix
+++ b/pkgs/by-name/we/weaviate/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "weaviate";
-  version = "1.41.0";
+  version = "1.41.3";
 
   src = fetchFromGitHub {
     owner = "weaviate";
     repo = "weaviate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lEInQfp9h5ndWvXJVj4BSmlDRvTf2/Li/bY2JU/nX8E=";
+    hash = "sha256-ec0yZCB9dmg7CST6oOGH17+WWLZ+vvPzussF33RRvVk=";
   };
 
-  vendorHash = "sha256-jfEiEkMu+v+cWxUwqfTpxtqEQB4kzLhrSh1DVny58rY=";
+  vendorHash = "sha256-qyBCFsfxB/d/9eg50HkuS7D5H0myzQfmIa0Y24LWCuU=";
 
   subPackages = [ "cmd/weaviate-server" ];
 
