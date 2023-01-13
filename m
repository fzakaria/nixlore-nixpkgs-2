From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flintlock: 0.4.0 -> 0.5.0
Date: Fri, 13 Jan 2023 22:53:14 +0000
Message-ID: <210591.patch.4e2bc932ee85@nixpkgs.nixlore.dev>
In-Reply-To: <210591@nixpkgs.nixlore.dev>
References: <210591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210591/commits/4e2bc932ee8545bd033a8b6085fbbd88b6867f18
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/weaveworks/flintlock/compare/v0.4.0...v0.5.0
---
 pkgs/applications/virtualization/flintlock/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/flintlock/default.nix b/pkgs/applications/virtualization/flintlock/default.nix
index 982530dad749..fdc8f59cdd79 100644
--- a/pkgs/applications/virtualization/flintlock/default.nix
+++ b/pkgs/applications/virtualization/flintlock/default.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec{
   pname = "flintlock";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "weaveworks";
     repo = "flintlock";
     rev = "v${version}";
-    sha256 = "sha256-kHrVpQ4E8b1YV+ofZwd4iGJ9ucVUUam6rxdpOGmvRR4=";
+    sha256 = "sha256-acIW5ap7t5uviLO8sb46Wr0OHE+2Yp1OiBPS6BOcXWA=";
   };
 
-  vendorSha256 = "sha256-A3LrikB2KrnSI+OREiLmlkTFpRKQWRB8w4OJ6ApX7oY=";
+  vendorSha256 = "sha256-Xqk7yCEGHRnIlxd+aXvbnsOlbKFWnglrw6eSkCpsiXg=";
 
   subPackages = [ "cmd/flintlock-metrics" "cmd/flintlockd" ];
 
