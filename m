From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.chat-downloader: 0.2.6 -> 0.2.7
Date: Tue, 23 May 2023 23:32:54 +0000
Message-ID: <233697.patch.fd4ce7d6aa67@nixpkgs.nixlore.dev>
In-Reply-To: <233697@nixpkgs.nixlore.dev>
References: <233697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233697/commits/fd4ce7d6aa6735dbbe10619795d8758e5e013666
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/xenova/chat-downloader/releases/tag/v0.2.7
---
 pkgs/development/python-modules/chat-downloader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chat-downloader/default.nix b/pkgs/development/python-modules/chat-downloader/default.nix
index 37768fb0d0f6..7bcb98a4efea 100644
--- a/pkgs/development/python-modules/chat-downloader/default.nix
+++ b/pkgs/development/python-modules/chat-downloader/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "chat-downloader";
-  version = "0.2.6";
+  version = "0.2.7";
   format = "setuptools";
 
   src = fetchPypi {
     inherit version pname;
-    hash = "sha256-r5322xFQ2gY3Aaj/567pYen9Iw6By++xvBcmLLtFpnI=";
+    hash = "sha256-FKdeuw4MEy1ZNeOCYllYxxFBUj2/fy0r/pxJv8FpOso=";
   };
 
   propagatedBuildInputs = [
