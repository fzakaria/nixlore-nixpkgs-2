From: "Luka Blaskovic" <lblasc@znode.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: 4.4 -> 4.5
Date: Wed, 14 Dec 2022 21:56:15 +0000
Message-ID: <206137.patch.472c279548f9@nixpkgs.nixlore.dev>
In-Reply-To: <206137@nixpkgs.nixlore.dev>
References: <206137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206137/commits/472c279548f95e20038ab61710cad1b94b19fa3f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/quickemu-project/quickemu/releases/tag/4.5
(cherry picked from commit 3039dc51985cb681fe5a3ef9feb6b5a3518453d3)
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
