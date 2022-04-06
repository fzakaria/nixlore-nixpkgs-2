From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply format/lint with nixfmt
Date: Wed, 06 Apr 2022 07:01:21 +0000
Message-ID: <167488.patch.18c178e27cbf@nixpkgs.nixlore.dev>
In-Reply-To: <167488@nixpkgs.nixlore.dev>
References: <167488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167488/commits/18c178e27cbf4575a1e58bd4c2172884efb34415
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/dockutil/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
index 141ccd63370b..5e4187f07280 100644
--- a/pkgs/os-specific/darwin/dockutil/default.nix
+++ b/pkgs/os-specific/darwin/dockutil/default.nix
@@ -4,9 +4,10 @@ stdenv.mkDerivation rec {
   version = "3.0.2";
 
   src = fetchurl {
-      url    = "https://github.com/kcrawford/dockutil/releases/download/${version}/dockutil-${version}.pkg";
-      sha256 = "175137ea747e83ed221d60b18b712b256ed31531534cde84f679487d337668fd";
-    };
+    url =
+      "https://github.com/kcrawford/dockutil/releases/download/${version}/dockutil-${version}.pkg";
+    sha256 = "175137ea747e83ed221d60b18b712b256ed31531534cde84f679487d337668fd";
+  };
 
   dontBuild = true;
 
