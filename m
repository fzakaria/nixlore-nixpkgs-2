From: "tobim" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/tools/package-management/nix/default.nix
Date: Wed, 09 Nov 2022 21:29:21 +0000
Message-ID: <200433.patch.2b2e1801ec2c@nixpkgs.nixlore.dev>
In-Reply-To: <200433@nixpkgs.nixlore.dev>
References: <200433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200433/commits/2b2e1801ec2ce78dd2de1667a535c56bffbc13ce
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Burns <52847440+r-burns@users.noreply.github.com>
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 295015b9b8e5..08b1cd853cd2 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -30,8 +30,8 @@ let
   });
 
   libstore-link-to-aws-crt-cpp-patch = fetchpatch {
-    url = "https://github.com/NixOS/nix/pull/7294/commits/07f2cb1e8f03784041475c27c2ba0aac7be6c0b7";
-    sha256 = "sha256-xz7QnWVCI12lX1000Zr9UpB93b10t1HS9y/5n5FYf8Q=";
+    url = "https://github.com/NixOS/nix/pull/7294/commits/07f2cb1e8f03784041475c27c2ba0aac7be6c0b7.patch";
+    sha256 = "sha256-ez6UENPO20snei691VmTSuWn/Tcr0sp5xxn9Gb2AVAM=";
   };
 
   common = args:
