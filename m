From: "James Andariese" <james@strudelline.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/os-specific/darwin/yabai/default.nix
Date: Thu, 29 Jul 2021 02:21:14 +0000
Message-ID: <131911.patch.4176bf3f558f@nixpkgs.nixlore.dev>
In-Reply-To: <131911@nixpkgs.nixlore.dev>
References: <131911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131911/commits/4176bf3f558fb1f67fcbdf2deaee6df91fa4c387
X-GitHub-Login: jamesandariese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

incorporate feedback

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/os-specific/darwin/yabai/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index 646740736127..b92adf4b073d 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -5,13 +5,12 @@ stdenv.mkDerivation rec {
 
   XCODE_APP = xcode;
 
-  src =
-    fetchFromGitHub {
-      owner = "koekeishiya";
-      repo = pname;
-      rev = "v${version}";
-      sha256 = "1gd88s3a05qvvyjhk5wpw1crb7p1gik1gdxn7pv2vq1x7zyvzvph";
-    };
+  src = fetchFromGitHub {
+    owner = "koekeishiya";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1gd88s3a05qvvyjhk5wpw1crb7p1gik1gdxn7pv2vq1x7zyvzvph";
+  };
 
   patches = [
       ./xcode.patch
