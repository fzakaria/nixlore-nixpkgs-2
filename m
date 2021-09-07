From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/prusa-slicer/super-slicer.nix
Date: Tue, 07 Sep 2021 06:19:59 +0000
Message-ID: <136962.patch.17162cdbc0a5@nixpkgs.nixlore.dev>
In-Reply-To: <136962@nixpkgs.nixlore.dev>
References: <136962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136962/commits/17162cdbc0a55dd8e7ac3b96136cf78752ffa9d3
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/super-slicer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
index b850d3edb94c..479e497e3418 100644
--- a/pkgs/applications/misc/prusa-slicer/super-slicer.nix
+++ b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
@@ -13,9 +13,9 @@ let
     inherit version pname;
 
     src = fetchFromGitHub {
-      inherit sha256;
       owner = "supermerill";
       repo = "SuperSlicer";
+      inherit sha256;
       rev = version;
       fetchSubmodules = true;
     };
