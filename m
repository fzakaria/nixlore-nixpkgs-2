From: "Rosario Pulella" <RosarioPulella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave: 1.18.78 -> 1.19.86
Date: Thu, 21 Jan 2021 05:47:52 +0000
Message-ID: <110277.patch.dd0e62a99ce2@nixpkgs.nixlore.dev>
In-Reply-To: <110277@nixpkgs.nixlore.dev>
References: <110277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110277/commits/dd0e62a99ce2560b012b93a7bc5a3fc2a2d82be1
X-GitHub-Login: Rosuavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/brave/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index a286915e8786..1814420ca5b5 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -88,11 +88,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "brave";
-  version = "1.18.78";
+  version = "1.19.86";
 
   src = fetchurl {
     url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
-    sha256 = "3M5W3BWGHtP+kfZZsH1nVzyGAsub4gjXyBwO8kR/Qvs=";
+    sha256 = "1ms75dbq6wdqq8x5wmz7i2rya04n29nr93blmn7k4k4q3dz32yby";
   };
 
   dontConfigure = true;
