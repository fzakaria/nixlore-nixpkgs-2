From: "MatthiasBenaets" <matthias.benaets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] new-lg4ff: 0.3.3 -> 0.4.0
Date: Thu, 17 Nov 2022 06:49:58 +0000
Message-ID: <201600.patch.84f5df939ec7@nixpkgs.nixlore.dev>
In-Reply-To: <201600@nixpkgs.nixlore.dev>
References: <201600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201600/commits/84f5df939ec76c496147313e61f7ee4935a13059
X-GitHub-Login: MatthiasBenaets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/new-lg4ff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
index df2b66e9079a..26b0f67b6c43 100644
--- a/pkgs/os-specific/linux/new-lg4ff/default.nix
+++ b/pkgs/os-specific/linux/new-lg4ff/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "new-lg4ff";
-  version = "0.3.3";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "berarma";
     repo = "new-lg4ff";
     rev = "${version}";
-    sha256 = "+05xDpNI4m6wTS+YPgA0fP4iM10nMOZOtCrdQxpevBU=";
+    sha256 = "ZFwNdeJcSxzWtqjOF86SZpqhuz8jXZ2drvlQeIqsaNY=";
   };
 
   preBuild = ''
