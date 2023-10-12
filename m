From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave: 1.58.137 -> 1.59.117
Date: Thu, 12 Oct 2023 21:47:24 +0000
Message-ID: <260777.patch.421098056416@nixpkgs.nixlore.dev>
In-Reply-To: <260777@nixpkgs.nixlore.dev>
References: <260777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260777/commits/421098056416121d8f2e2bdcd1f5efc70f2dccff
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://community.brave.com/t/release-channel-1-59-117/509958
(cherry picked from commit 386b2f2ba60e109e7891ad080d9f816c7bc8efb2)
---
 pkgs/applications/networking/browsers/brave/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 573cfac518e8..eea94d258842 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -90,11 +90,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "brave";
-  version = "1.58.137";
+  version = "1.59.117";
 
   src = fetchurl {
     url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
-    sha256 = "sha256-6vsdQU9NbEKFp/1A0bNQvutF4I+vI0zfrx70QvU1KV4=";
+    sha256 = "sha256-yckxTKAgglk6YRXist9RZufZdI22iitecmb01NmYPGQ=";
   };
 
   dontConfigure = true;
