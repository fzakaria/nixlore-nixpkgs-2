From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tahoe-lafs: unstable-2021-07-09 -> tahoe-lafs-1.18.0
Date: Tue, 27 Jun 2023 17:18:41 +0000
Message-ID: <240166.patch.d2ec3152115a@nixpkgs.nixlore.dev>
In-Reply-To: <240166@nixpkgs.nixlore.dev>
References: <240166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240166/commits/d2ec3152115a0ab58f124e751e1706bc69111061
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tahoe-lafs/tahoe-lafs/compare/8e28a9d0e02fde2388aca549da2b5c452ac4337f...tahoe-lafs-1.18.0
---
 pkgs/tools/networking/p2p/tahoe-lafs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
index 620d953c88bc..db59f644e5f4 100644
--- a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
+++ b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "tahoe-lafs";
-  version = "unstable-2021-07-09";
+  version = "tahoe-lafs-1.18.0";
 
   src = fetchFromGitHub {
     owner = "tahoe-lafs";
