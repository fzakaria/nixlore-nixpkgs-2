From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] try: 0.1.0 -> 0.2.0
Date: Sun, 03 Sep 2023 07:18:52 +0000
Message-ID: <253063.patch.c634db7a99f0@nixpkgs.nixlore.dev>
In-Reply-To: <253063@nixpkgs.nixlore.dev>
References: <253063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253063/commits/c634db7a99f0dcb37446a8446441914ff086f1d0
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/try/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/try/default.nix b/pkgs/tools/admin/try/default.nix
index e44f92d1002bb..4ab78210afca3 100644
--- a/pkgs/tools/admin/try/default.nix
+++ b/pkgs/tools/admin/try/default.nix
@@ -1,12 +1,12 @@
 { stdenvNoCC, lib, fetchFromGitHub, fuse-overlayfs, util-linux, makeWrapper }:
 stdenvNoCC.mkDerivation rec {
   pname = "try";
-  version = "0.1.0";
+  version = "0.2.0";
   src = fetchFromGitHub {
     owner = "binpash";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-TTKr22FwXfPL/YrFT+r12nFSxbk/47N6rrb3Vw/lSPI=";
+    hash = "sha256-2EDRVwW4XzQhd7rAM2rDuR94Fkaq4pH5RTooFEBBh5g=";
   };
   nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
