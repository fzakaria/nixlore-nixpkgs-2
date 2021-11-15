From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gprbuild, gprbuild-boot: bump gprconfig_kb to 22.0.0
Date: Mon, 15 Nov 2021 22:16:25 +0000
Message-ID: <146191.patch.c8fad26f1d43@nixpkgs.nixlore.dev>
In-Reply-To: <146191@nixpkgs.nixlore.dev>
References: <146191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146191/commits/c8fad26f1d4359057574d20185a2f7e48938bcc4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gprconfig_kb finally also saw a new release, so it matches the gprbuild
version again.
---
 pkgs/development/tools/build-managers/gprbuild/boot.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gprbuild/boot.nix b/pkgs/development/tools/build-managers/gprbuild/boot.nix
index 8291b4066ad1..060a74314bd4 100644
--- a/pkgs/development/tools/build-managers/gprbuild/boot.nix
+++ b/pkgs/development/tools/build-managers/gprbuild/boot.nix
@@ -13,8 +13,8 @@ let
     name = "gprconfig-kb-${version}-src";
     owner = "AdaCore";
     repo = "gprconfig_kb";
-    rev = "v21.0.0"; # TODO(@sternenseemann): no 22.0.0 yet
-    sha256 = "11qmzfdd0ipmhxl4k2hjidqc9i40bywrfkbiivd3lhscxca5pxpg";
+    rev = "v${version}";
+    sha256 = "0zvd0v5cz0zd1hfnhdd91c6sr3bbv1w715j2gvzx3vxlpx1c2q4n";
   };
 in
 
