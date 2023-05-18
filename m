From: "Bjarne" <14915246+DasenB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider 1.6.0 -> 1.6.1
Date: Thu, 18 May 2023 21:05:05 +0000
Message-ID: <232708.patch.a4449ccc38bb@nixpkgs.nixlore.dev>
In-Reply-To: <232708@nixpkgs.nixlore.dev>
References: <232708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232708/commits/a4449ccc38bbbdeb307891e3f21491f1cbda282d
X-GitHub-Login: DasenB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed version, URL and hash.
The previous repository has been archived and moved to a new repository within the same organization.
---
 pkgs/applications/audio/cider/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/cider/default.nix b/pkgs/applications/audio/cider/default.nix
index dfbe70194bbe..e6bd6aafe7ad 100644
--- a/pkgs/applications/audio/cider/default.nix
+++ b/pkgs/applications/audio/cider/default.nix
@@ -2,11 +2,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "cider";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchurl {
-    url = "https://github.com/ciderapp/cider-releases/releases/download/v${version}/Cider-${version}.AppImage";
-    sha256 = "sha256-fbeUl+vQpEdP17m3koblKv9z4CRpLNYtVQf7bs8ZP1M=";
+    url = "https://github.com/ciderapp/Cider/releases/download/v${version}/Cider-${version}.AppImage";
+    sha256 = "sha256-t3kslhb6STPemdBN6fXc8jcPgNrlnGzcAUQ3HAUB7Yw=";
   };
 
   extraInstallCommands =
