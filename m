From: "Daniel Hwang" <whadmia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopodder: 1.4.5 -> 1.5.0
Date: Sun, 13 Dec 2026 07:54:33 +0000
Message-ID: <601734.patch.8c312bebe626@nixpkgs.nixlore.dev>
In-Reply-To: <601734@nixpkgs.nixlore.dev>
References: <601734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601734/commits/8c312bebe6265dc5df1a66dc9a7e3236f3f9b0b1
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopodder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
index 56e1e5442a4b..cb810ff84e48 100644
--- a/pkgs/by-name/go/gopodder/package.nix
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopodder";
-  version = "1.4.5";
+  version = "1.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cbrgm";
     repo = "gopodder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MCC1jehLvh1Vy9VwM/Qc7KbW7XPZLQwobYfuII0zuYU=";
+    hash = "sha256-ji5CujyQqEzQic6HTeFGrYj/F7QodaIY+XOeX+mFhDM=";
   };
 
-  vendorHash = "sha256-I4setuCnEKSiyN2uObyHGeHU5YQfOJWWOQe7KifXypQ=";
+  vendorHash = "sha256-QUwC8xj3rHh1NMbOUqSVyx4RnFdlh2N10DzIku1C52g=";
 
   dontPatchELF = true;
 
