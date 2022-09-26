From: "Pogobanane" <aenderboy@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider: 1.4.1.1680 -> 1.5.6
Date: Mon, 26 Sep 2022 14:01:20 +0000
Message-ID: <193035.patch.f8e121e3ca28@nixpkgs.nixlore.dev>
In-Reply-To: <193035@nixpkgs.nixlore.dev>
References: <193035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193035/commits/f8e121e3ca28b364bae0a8b9994e278438549238
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 49f8e6388c02038bba2ec677c59aea9e3ea16c8c)
---
 pkgs/applications/audio/cider/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/cider/default.nix b/pkgs/applications/audio/cider/default.nix
index bb59a6d498c5..7a042f6ceb1e 100644
--- a/pkgs/applications/audio/cider/default.nix
+++ b/pkgs/applications/audio/cider/default.nix
@@ -2,11 +2,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "cider";
-  version = "1.4.1.1680";
+  version = "1.5.6";
 
   src = fetchurl {
-    url = "https://github.com/ciderapp/cider-releases/releases/download/v${version}/Cider-${builtins.concatStringsSep "." (lib.take 3 (lib.splitVersion version))}-alpha.${builtins.elemAt (lib.splitVersion version) 3}.AppImage";
-    sha256 = "sha256-hEv+vfMMH+Trwa1UF5R8EtyYeyiRVLP0BrXOK2+1q8M=";
+    url = "https://github.com/ciderapp/cider-releases/releases/download/v${version}/Cider-${version}.AppImage";
+    sha256 = "sha256-gn0dRoPPolujZ1ukuo/esSLwbhiPdcknIe9+W6iRaYw=";
   };
 
   extraInstallCommands =
