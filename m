From: "Charlotte Van Petegem" <charlotte.vanpetegem@ugent.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtile: 0.21.0 -> 0.22.1
Date: Thu, 22 Sep 2022 11:10:41 +0000
Message-ID: <192421.patch.10d2104dcd36@nixpkgs.nixlore.dev>
In-Reply-To: <192421@nixpkgs.nixlore.dev>
References: <192421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192421/commits/10d2104dcd36dbe356f5ac83054b38a40f113a91
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/qtile/qtile/releases/tag/v0.22.0
https://github.com/qtile/qtile/releases/tag/v0.22.1
---
 pkgs/applications/window-managers/qtile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index 93636ae36b01..1279397cccc2 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -16,13 +16,13 @@
 let
   unwrapped = python3Packages.buildPythonPackage rec {
     pname = "qtile";
-    version = "0.21.0";
+    version = "0.22.1";
 
     src = fetchFromGitHub {
       owner = "qtile";
       repo = "qtile";
       rev = "v${version}";
-      sha256 = "3QCI1TZIh1LcWuklVQkqgR1MQphi6CzZKc1UZcytV0k=";
+      hash = "sha256-HOyExVKOqZ4OeNM1/AiXQeiUV+EbSJLEjWEibm07ff8=";
     };
 
     patches = [
