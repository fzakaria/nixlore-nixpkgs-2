From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coyim: 0.3.11 -> 0.4
Date: Fri, 22 Apr 2022 10:23:34 +0000
Message-ID: <169757.patch.bcc77acd34be@nixpkgs.nixlore.dev>
In-Reply-To: <169757@nixpkgs.nixlore.dev>
References: <169757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169757/commits/bcc77acd34be49dc175988205b0bfc83bc497f14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/coyim/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/coyim/default.nix b/pkgs/applications/networking/instant-messengers/coyim/default.nix
index 7e2f2422573a..d480a150ce1c 100644
--- a/pkgs/applications/networking/instant-messengers/coyim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/coyim/default.nix
@@ -3,7 +3,7 @@
 
 buildGoPackage rec {
   pname = "coyim";
-  version = "0.3.11";
+  version = "0.4";
 
   goPackagePath = "github.com/coyim/coyim";
 
@@ -11,7 +11,7 @@ buildGoPackage rec {
     owner = "coyim";
     repo = "coyim";
     rev = "v${version}";
-    sha256 = "1g8nf56j17rdhhj7pv3ha1rb2mfc0mdvyzl35pgcki08w7iw08j3";
+    sha256 = "sha256-dpTU5Tx1pfUGZMt9QNEYDytgArhhvEvh1Yvj6IAjgeI=";
   };
 
   nativeBuildInputs = [ pkg-config wrapGAppsHook ];
