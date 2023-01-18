From: "Sunghoon Kang" <me@hoon.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upbound: 0.12.2 -> 0.15.0
Date: Wed, 18 Jan 2023 14:48:58 +0000
Message-ID: <211405.patch.9ee9a0f5ee1b@nixpkgs.nixlore.dev>
In-Reply-To: <211405@nixpkgs.nixlore.dev>
References: <211405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211405/commits/9ee9a0f5ee1b580db53fd2552428f72b62472ae5
X-GitHub-Login: devholic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sunghoon Kang <me@hoon.dev>
---
 pkgs/development/tools/upbound/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/upbound/default.nix b/pkgs/development/tools/upbound/default.nix
index e1ff9841353d..59f0c9d247cf 100644
--- a/pkgs/development/tools/upbound/default.nix
+++ b/pkgs/development/tools/upbound/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "upbound";
-  version = "0.12.2";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = "up";
     rev = "v${version}";
-    sha256 = "sha256-tbYUxqDtMIlHJ+bIE9PDDhPTSQKaZYObuRFSyRkh8+Y=";
+    sha256 = "sha256-0nCGBHyaAgSKn+gkiORe3PCuJFiPEN9yRO3vn0tyji8=";
   };
 
-  vendorSha256 = "sha256-EeGNH/ka9Mt0vVtZfizXdTqf1f3H1aM5GITUyp+2FxM=";
+  vendorSha256 = "sha256-eueYdAlcH1hqE6EKrwpOrchVYhZg76Fgn9oh8sbNuxU=";
 
   subPackages = [ "cmd/docker-credential-up" "cmd/up" ];
 
