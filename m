From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jot: 0.1.1 -> 0.1.2
Date: Tue, 25 Apr 2023 14:29:31 +0000
Message-ID: <228147.patch.dd8fb54c4db7@nixpkgs.nixlore.dev>
In-Reply-To: <228147@nixpkgs.nixlore.dev>
References: <228147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228147/commits/dd8fb54c4db75cce40b4c12e04dfbae13388050d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/jot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/jot/default.nix b/pkgs/applications/misc/jot/default.nix
index c6552e2d09fa..abfcc8e8eca3 100644
--- a/pkgs/applications/misc/jot/default.nix
+++ b/pkgs/applications/misc/jot/default.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "jot";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "araekiel";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-CgS9I05Om4JxAbPN0vxh2Y7dftIkVnZkRP7PY4kOfpw=";
+    sha256 = "sha256-Z8szd6ArwbGiHw7SeAah0LrrzUbcQYygX7IcPUYNxvM=";
   };
 
-  cargoSha256 = "sha256-8nRO01/hUKT6Jt7/3Sw2+aLU6hITSNl6nn9UEAvfyJY=";
+  cargoHash = "sha256-x61lOwMOOLD3RTdy3Ji+c7zcA1PCn09u75MyrPX/NbE=";
 
   meta = with lib; {
     description = "Rapid note management for the terminal";
