From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] berglas: 0.5.1 -> 0.5.3
Date: Tue, 30 Jun 2020 22:59:15 +0000
Message-ID: <91900.patch.abb206b97617@nixpkgs.nixlore.dev>
In-Reply-To: <91900@nixpkgs.nixlore.dev>
References: <91900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91900/commits/abb206b9761779ad555523a8efda8639943b1a14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/berglas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/berglas/default.nix b/pkgs/tools/admin/berglas/default.nix
index ecafb1397823..b5c23dddd7b8 100644
--- a/pkgs/tools/admin/berglas/default.nix
+++ b/pkgs/tools/admin/berglas/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "berglas";
-  version = "0.5.1";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0y393g36h35zzqyf5b10j6qq2jhvz83j17cmasnv6wbyrb3vnn0n";
+    sha256 = "0gww2yldaci6gczd0fg0rn0z8wf3d4p1xax4aihas7zizhb40s3z";
   };
 
   vendorSha256 = null;
