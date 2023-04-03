From: "Geraint Ballinger" <G3zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update doc/builders/special/darwin-builder.section.md
Date: Mon, 03 Apr 2023 14:05:46 +0000
Message-ID: <224480.patch.896b52a72510@nixpkgs.nixlore.dev>
In-Reply-To: <224480@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480/commits/896b52a7251094bf44f9959acd91aa06d3644a83
X-GitHub-Login: G3zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gabriella Gonzalez <GenuineGabriella@gmail.com>
---
 doc/builders/special/darwin-builder.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
index f8bf877fb53c..f0b9ca5daff1 100644
--- a/doc/builders/special/darwin-builder.section.md
+++ b/doc/builders/special/darwin-builder.section.md
@@ -90,8 +90,8 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
     };
   in {
 
-    darwinConfigurations = rec {
-      machine1 = darwinSystem rec {
+    darwinConfigurations = {
+      machine1 = darwinSystem {
         inherit system;
         modules = [
           {
