From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] murex: 3.1.3100 -> 4.1.1100
Date: Tue, 09 May 2023 05:41:01 +0000
Message-ID: <230813.patch.b54b8411ccf2@nixpkgs.nixlore.dev>
In-Reply-To: <230813@nixpkgs.nixlore.dev>
References: <230813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230813/commits/b54b8411ccf24f485bafa23f4d525b670ba0c468
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/murex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/murex/default.nix b/pkgs/shells/murex/default.nix
index 134f0a7ab185..53496fb69c36 100644
--- a/pkgs/shells/murex/default.nix
+++ b/pkgs/shells/murex/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "murex";
-  version = "3.1.3100";
+  version = "4.1.1100";
 
   src = fetchFromGitHub {
     owner = "lmorg";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-haYS3M3Cg+RBGbH5Af/9qcTkKroqx76r1Fb6Bf08lgY=";
+    sha256 = "sha256-Yiyx25pAB0ETMSCkWXQ3vtDqfxZpKvPT4B/y2URnWoA=";
   };
 
-  vendorHash = "sha256-GKgwll9Cl+FMYwn07F7d33VXl4a9lcC7muzNvRzmR4k=";
+  vendorHash = "sha256-9ENLuVlecZen+A/aywe8JK055yEy5D406+eYXmJyE3I=";
 
   subPackages = [ "." ];
 
