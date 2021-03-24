From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bee: 0.5.0 -> 0.5.3
Date: Wed, 24 Mar 2021 10:56:55 +0000
Message-ID: <117457.patch.82e4e5413f49@nixpkgs.nixlore.dev>
In-Reply-To: <117457@nixpkgs.nixlore.dev>
References: <117457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117457/commits/82e4e5413f49f4162ffb4f79b0350d4f4d62885e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/bee/bee.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/bee/bee.nix b/pkgs/applications/networking/bee/bee.nix
index b0d05d928c05..8ccb82d4174d 100644
--- a/pkgs/applications/networking/bee/bee.nix
+++ b/pkgs/applications/networking/bee/bee.nix
@@ -9,16 +9,16 @@ let
       rev = "824636a2c2629c329ab10275cef6a0b7395343ad";
       goVersionString = "g" + builtins.substring 0 7 rev;     # this seems to be some kind of standard of git describe...
       sha256 = "0ly1yqjq29arbak8lchdradf39l5bmxpbfir6ljjc7nyqdxz0sxg";
-      vendorSha256 = "sha256-w5ZijaK8Adt1ZHPMmXqRWq0v0jdprRKRu03rePtZLXA=";
+      vendorSha256 = "sha256-e3a1+BD8AKIJlwajA7GXZFqTjzpP/h3Hk1Qxxypx9kY=";
     };
     release = rec {
       pname = "bee";
-      version = "0.5.0";
+      version = "0.5.3";
       rev = "refs/tags/v${version}";
-      sha256 = "sha256-3Oy9RhgMPRFjUs3Dj8XUhAqoxx5BTi32OiK4Y8YEG2Q=";
-      vendorSha256 = "sha256-w5ZijaK8Adt1ZHPMmXqRWq0v0jdprRKRu03rePtZLXA=";
+      sha256 = "sha256-W58M05LuIORnWdNzrKmycwhWbdmjyjqxZ3H0vtQ+5XA=";
+      vendorSha256 = "sha256-e3a1+BD8AKIJlwajA7GXZFqTjzpP/h3Hk1Qxxypx9kY=";
     };
-    "0.5.0" = release;
+    "0.5.3" = release;
     "0.4.1" = rec {
       pname = "bee";
       version = "0.4.1";
