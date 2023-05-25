From: "Henri Rosten" <henri.rosten@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: temp commit
Date: Thu, 25 May 2023 09:16:36 +0000
Message-ID: <233951.patch.0748fa66e612@nixpkgs.nixlore.dev>
In-Reply-To: <233951@nixpkgs.nixlore.dev>
References: <233951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233951/commits/0748fa66e6127a64d70d8959f9347cbcf58d5aa0
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Henri Rosten <henri.rosten@unikie.com>
---
 pkgs/os-specific/linux/shadow/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
index f0e2c281aa56..283390c9c795 100644
--- a/pkgs/os-specific/linux/shadow/default.nix
+++ b/pkgs/os-specific/linux/shadow/default.nix
@@ -85,6 +85,9 @@ stdenv.mkDerivation rec {
     # Move the su binary into the su package
     mkdir -p $su/bin
     mv $out/bin/su $su/bin
+
+    # Meaningless change
+    echo "test"
   '';
 
   enableParallelBuilding = true;
