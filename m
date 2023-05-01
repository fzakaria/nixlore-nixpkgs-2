From: "Tom Hall" <tahall256@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arianna: 1.0.0 -> 1.0.1
Date: Mon, 01 May 2023 22:45:06 +0000
Message-ID: <229375.patch.70ae8a5df99d@nixpkgs.nixlore.dev>
In-Reply-To: <229375@nixpkgs.nixlore.dev>
References: <229375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229375/commits/70ae8a5df99d4ade4c2b43980912059a0e680318
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/arianna/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/arianna/default.nix b/pkgs/applications/misc/arianna/default.nix
index 0c937e532911..cf5ff876bd42 100644
--- a/pkgs/applications/misc/arianna/default.nix
+++ b/pkgs/applications/misc/arianna/default.nix
@@ -19,14 +19,14 @@
 
 mkDerivation rec {
   pname = "arianna";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "graphics";
     repo = "arianna";
     rev = "v${version}";
-    hash = "sha256-X3PDGWsQ8Alj5fisZC1tTHQDLPmjtiLw0X9gMvh5KFI=";
+    hash = "sha256-IETqKVIWeICFgqmBSVz8ea8100hHGXIo5S3O0OaIC04=";
   };
 
   nativeBuildInputs = [
