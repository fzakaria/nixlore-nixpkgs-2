From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-tui: 0.9.0 -> 0.9.1
Date: Sun, 02 Apr 2023 16:14:06 +0000
Message-ID: <224380.patch.6ff8487dfcc4@nixpkgs.nixlore.dev>
In-Reply-To: <224380@nixpkgs.nixlore.dev>
References: <224380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224380/commits/6ff8487dfcc45779547a9a5b72556d9d93e99470
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/containers/podman-tui/releases/tag/v0.9.1
diff: https://github.com/containers/podman-tui/compare/v0.9.0...v0.9.1
---
 pkgs/applications/virtualization/podman-tui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/podman-tui/default.nix b/pkgs/applications/virtualization/podman-tui/default.nix
index c5b8dbb12093..170e9656f032 100644
--- a/pkgs/applications/virtualization/podman-tui/default.nix
+++ b/pkgs/applications/virtualization/podman-tui/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "podman-tui";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman-tui";
     rev = "v${version}";
-    hash = "sha256-qw7ylukG7M31rUtoZqbcjWchcEB14uvb2k1cjIjy8qA=";
+    hash = "sha256-0iI417mwmwph4wjuusaWY0kGtVsQy7i+eZvE1tYiINY=";
   };
 
   vendorHash = null;
