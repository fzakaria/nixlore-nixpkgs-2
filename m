From: "Luka Blaskovic" <lblasc@znode.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: 4.4 -> 4.5
Date: Tue, 13 Dec 2022 06:36:08 +0000
Message-ID: <205882.patch.3039dc51985c@nixpkgs.nixlore.dev>
In-Reply-To: <205882@nixpkgs.nixlore.dev>
References: <205882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205882/commits/3039dc51985cb681fe5a3ef9feb6b5a3518453d3
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/quickemu-project/quickemu/releases/tag/4.5
---
 pkgs/development/quickemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
index a02761a9a022..d5b56f585eca 100644
--- a/pkgs/development/quickemu/default.nix
+++ b/pkgs/development/quickemu/default.nix
@@ -50,13 +50,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "quickemu";
-  version = "4.4";
+  version = "4.5";
 
   src = fetchFromGitHub {
     owner = "quickemu-project";
     repo = "quickemu";
     rev = version;
-    hash = "sha256-82ojq1WTcgkVh+DQup2ymmqa6d6+LVR2p5cqEHA3hSM=";
+    hash = "sha256-31f4BIIYCh2acbueUtGZShKnlhctd1FfKkFqsNiUqrI=";
   };
 
   postPatch = ''
