From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: 2.20.3 -> 2.20.6
Date: Sun, 13 Dec 2026 17:10:00 +0000
Message-ID: <601932.patch.99d72469d46c@nixpkgs.nixlore.dev>
In-Reply-To: <601932@nixpkgs.nixlore.dev>
References: <601932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601932/commits/99d72469d46c7352ed3c4f46fb24864ddf68c4fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index e0c68b5b32cf..acd4492abb02 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -11,7 +11,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "goreleaser";
-  version = "2.20.3";
+  version = "2.20.6";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGo127Module (finalAttrs: {
     owner = "goreleaser";
     repo = "goreleaser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IWe/MJ1msbb9E2N2afHGif9B1FS5eH6GfWeJ4RRVtEQ=";
+    hash = "sha256-lSLSQ9VRhpldDoY5h6AuIjvlyv/xPF7JVrV+8bZT1j8=";
   };
 
-  vendorHash = "sha256-oaPXv/GEJqnAza6+wZAXwQ02Qh/LhkzEAA7Bj9BRhig=";
+  vendorHash = "sha256-DrFVqBhPTJd49r+WzTr4L0LrJk2klzz/1s7dfQhoeF8=";
 
   ldflags = [
     "-s"
