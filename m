From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] all-packages: remove duplicate cozy-drive item
Date: Sat, 05 Mar 2022 10:19:34 +0000
Message-ID: <162870.patch.9908fd3116ab@nixpkgs.nixlore.dev>
In-Reply-To: <162870@nixpkgs.nixlore.dev>
References: <162870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162870/commits/9908fd3116aba6914a57716ea0157053db70219b
X-GitHub-Login: Simarra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05984d3573f2..3b53cd082929 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25053,8 +25053,6 @@ with pkgs;
 
   cozy-drive = callPackage ../applications/networking/cozy-drive {};
 
-  cozy-drive = callPackage ../applications/networking/cozy-drive {};
-
   cq-editor = libsForQt5.callPackage ../applications/graphics/cq-editor {
     python3Packages = python37Packages;
   };
