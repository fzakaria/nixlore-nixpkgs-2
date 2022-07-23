From: "Shane Sveller" <shanesveller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad-pack: 2022-05-12 -> 0.0.1-techpreview.3
Date: Sat, 23 Jul 2022 17:25:09 +0000
Message-ID: <182615.patch.1e9f59d59024@nixpkgs.nixlore.dev>
In-Reply-To: <182615@nixpkgs.nixlore.dev>
References: <182615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182615/commits/1e9f59d59024aba8799d3987c304cf5603b48542
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hashicorp/nomad-pack/releases/tag/v0.0.1-techpreview.3

https://github.com/hashicorp/nomad-pack/compare/bee6e8e078ff31fee916b864fbf3648294dbcdf5...v0.0.1-techpreview.3
---
 .../networking/cluster/nomad-pack/default.nix             | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nomad-pack/default.nix b/pkgs/applications/networking/cluster/nomad-pack/default.nix
index 5c5cb7c4a61d..65b012a10a0d 100644
--- a/pkgs/applications/networking/cluster/nomad-pack/default.nix
+++ b/pkgs/applications/networking/cluster/nomad-pack/default.nix
@@ -5,17 +5,17 @@
 
 buildGoModule rec {
   pname = "nomad-pack";
-  version = "2022-05-12";
-  rev   = "bee6e8e078ff31fee916b864fbf3648294dbcdf5";
+  version = "0.0.1-techpreview.3";
+  rev   = "3b4163b3b826c8408ae824238daaa45307d03380";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = pname;
     inherit rev;
-    sha256 = "sha256-28Dx9z7T+4WXl4voAzlSR2h3HcZMSzOuX7FHLJ4q9Sc=";
+    sha256 = "sha256-Br+BJRAo9qSJQjg2awQTnsYz76WReVWsTUw6XoUb1YY=";
   };
 
-  vendorSha256 = "sha256-hPsO842gmk77qc27slV2TiYNI7Ofw1RqGgcLP1gdgJ0=";
+  vendorSha256 = "sha256-dUPDwKdkBXBfyfbFxrpgHwZ0Q5jB7aamClNmv+tLCGA=";
 
   # skip running go tests as they require network access
   doCheck = false;
