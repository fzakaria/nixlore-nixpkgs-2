From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wakapi: 2.18.2 -> 2.19.1
Date: Sun, 13 Dec 2026 21:37:55 +0000
Message-ID: <602057.patch.f18a69cbaacd@nixpkgs.nixlore.dev>
In-Reply-To: <602057@nixpkgs.nixlore.dev>
References: <602057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602057/commits/f18a69cbaacd79fd555948dc9c013f6e4b159ca9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wakapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
index 042115247d7e..04a60c33ceb4 100644
--- a/pkgs/by-name/wa/wakapi/package.nix
+++ b/pkgs/by-name/wa/wakapi/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 let
-  version = "2.18.2";
+  version = "2.19.1";
 in
 buildGoLatestModule {
   pname = "wakapi";
@@ -16,10 +16,10 @@ buildGoLatestModule {
     owner = "muety";
     repo = "wakapi";
     tag = version;
-    hash = "sha256-WyWgzjwoxj4aVXoATgAYuYXNc+gIQQBv9wmz5tL8tEQ=";
+    hash = "sha256-An2s/bwpfI7CEahkfpc3bOq+AxDICeaNOxJyc5vj1k0=";
   };
 
-  vendorHash = "sha256-Hi79vUDBf29GU6s60cZqvxg7hYVsUyiUj92O4AJQpxw=";
+  vendorHash = "sha256-/jOe6MqV8dUMqIUV87xuICYvx3ZzCj+OL1eVWIif1Zg=";
 
   # Not a go module required by the project, contains development utilities
   excludedPackages = [ "scripts" ];
