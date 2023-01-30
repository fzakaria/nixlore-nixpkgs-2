From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devspace: 6.2.4 -> 6.2.5
Date: Mon, 30 Jan 2023 20:27:08 +0000
Message-ID: <213637.patch.d9ac5222e51d@nixpkgs.nixlore.dev>
In-Reply-To: <213637@nixpkgs.nixlore.dev>
References: <213637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213637/commits/d9ac5222e51db3272d2dda880bc27ddaf9942cc5
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/devspace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/devspace/default.nix b/pkgs/development/tools/misc/devspace/default.nix
index 8dddea94f05e..b34c460fa16c 100644
--- a/pkgs/development/tools/misc/devspace/default.nix
+++ b/pkgs/development/tools/misc/devspace/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "devspace";
-  version = "6.2.4";
+  version = "6.2.5";
 
   src = fetchFromGitHub {
     owner = "loft-sh";
     repo = "devspace";
     rev = "v${version}";
-    sha256 = "sha256-Y2MFxceOS3H4Ya0EupgQqtOnkhEk6DXbg6rix3J9OtM=";
+    sha256 = "sha256-IdJlYCoI8wTl1kIY5M5Lfn+Y9WjSZkLuWI5pFsfAO0I=";
   };
 
   vendorSha256 = null;
