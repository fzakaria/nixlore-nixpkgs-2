From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] Update pkgs/applications/virtualization/open-vm-tools/default.nix
Date: Wed, 30 Mar 2022 02:22:17 +0000
Message-ID: <166351.patch.decd6b85272b@nixpkgs.nixlore.dev>
In-Reply-To: <166351@nixpkgs.nixlore.dev>
References: <166351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166351/commits/decd6b85272b774a3d08152328b61aea349ee0bb
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 435a197faa52844b1d101c12f1be6214ac8a729f)
---
 pkgs/applications/virtualization/open-vm-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index 8fe161ed4b37..6018608a3f16 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     # Will be fixed in the release after 12.0.0
     (fetchpatch {
       url = "https://github.com/vmware/open-vm-tools/commit/de6d129476724668b8903e2a87654f50ba21b1b2.patch";
-      sha256 = "1xn76idqqilabmcr53h3skff3zb683kw3863im72aj04s6mzp40l";
+      sha256 = "1cqhm868g40kcp8qzzwq10zd4bah9ypaw1qawnli5d240mlkpfhh";
     })
   ];
 
