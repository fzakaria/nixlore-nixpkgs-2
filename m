From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bee: 0.5.0 -> 0.5.1
Date: Thu, 25 Feb 2021 07:09:38 +0000
Message-ID: <114321.patch.993b0231db21@nixpkgs.nixlore.dev>
In-Reply-To: <114321@nixpkgs.nixlore.dev>
References: <114321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114321/commits/993b0231db21d341e222e9ec9ae1897a463b3390
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/bee/bee.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/bee/bee.nix b/pkgs/applications/networking/bee/bee.nix
index 988a322e9f93..48d8e384a59c 100644
--- a/pkgs/applications/networking/bee/bee.nix
+++ b/pkgs/applications/networking/bee/bee.nix
@@ -9,16 +9,16 @@ let
       rev = "824636a2c2629c329ab10275cef6a0b7395343ad";
       goVersionString = "g" + builtins.substring 0 7 rev;     # this seems to be some kind of standard of git describe...
       sha256 = "0ly1yqjq29arbak8lchdradf39l5bmxpbfir6ljjc7nyqdxz0sxg";
-      vendorSha256 = "sha256-w5ZijaK8Adt1ZHPMmXqRWq0v0jdprRKRu03rePtZLXA=";
+      vendorSha256 = "sha256-19k0eRBoF6+IUS2aeOSwL7/D+TI2K+DhMtj6oDfi1L8=";
     };
     release = rec {
       pname = "bee";
-      version = "0.5.0";
+      version = "0.5.1";
       rev = "refs/tags/v${version}";
-      sha256 = "sha256-3Oy9RhgMPRFjUs3Dj8XUhAqoxx5BTi32OiK4Y8YEG2Q=";
-      vendorSha256 = "sha256-w5ZijaK8Adt1ZHPMmXqRWq0v0jdprRKRu03rePtZLXA=";
+      sha256 = "sha256-4p4N8OiMeLNjB7qZfpxsdOIVjJxA1iosJpK7/MdHWJk=";
+      vendorSha256 = "sha256-19k0eRBoF6+IUS2aeOSwL7/D+TI2K+DhMtj6oDfi1L8=";
     };
-    "0.5.0" = release;
+    "0.5.1" = release;
     "0.4.1" = rec {
       pname = "bee";
       version = "0.4.1";
