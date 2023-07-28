From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psitop: 1.0.0 -> 1.1.3
Date: Fri, 28 Jul 2023 21:37:47 +0000
Message-ID: <245960.patch.e847a2742aa1@nixpkgs.nixlore.dev>
In-Reply-To: <245960@nixpkgs.nixlore.dev>
References: <245960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245960/commits/e847a2742aa1f9a189f58c41f66c5959ac5a2ef5
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jamespwilliams/psitop/compare/1.0.0...1.1.3
---
 pkgs/applications/system/psitop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/system/psitop/default.nix b/pkgs/applications/system/psitop/default.nix
index a3080338b89a..cfcdf2488f6a 100644
--- a/pkgs/applications/system/psitop/default.nix
+++ b/pkgs/applications/system/psitop/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "psitop";
-  version = "1.0.0";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "jamespwilliams";
     repo = "psitop";
     rev = version;
-    hash = "sha256-C8WEbA7XXohKFz7QgII0LPU1eJ4Z7CSlmEOamgo4wQI=";
+    hash = "sha256-TD+NTlfmBtz+m2w2FnTcUIJQakpvVBCK/MAHfCrOue4=";
   };
 
   vendorHash = "sha256-oLtKpBvTsM5TbzfWIDfqgb7DL5D3Mldu0oimVeiUeSc=";
