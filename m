From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapsync: 2.200 -> 2.229
Date: Wed, 26 Oct 2022 17:56:08 +0000
Message-ID: <197948.patch.9f5b5a1faa98@nixpkgs.nixlore.dev>
In-Reply-To: <197948@nixpkgs.nixlore.dev>
References: <197948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197948/commits/9f5b5a1faa9836495cec2f29311c26d7da70abcd
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/imapsync/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
index 2782a854554e..5dd9ef122200 100644
--- a/pkgs/tools/networking/imapsync/default.nix
+++ b/pkgs/tools/networking/imapsync/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "imapsync";
-  version = "2.200";
+  version = "2.229";
 
   src = fetchFromGitHub {
     owner = "imapsync";
     repo = "imapsync";
     rev = "imapsync-${version}";
-    sha256 = "sha256-EM8nT9v6ZHpEG33/ibPqvfgFoAF36nhq6Y+RUWK4vR0=";
+    sha256 = "sha256-nlNePOV3Y0atEPSRByRo3dHj/WjIaefEDeWdMKTo4gc=";
   };
 
   postPatch = ''
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
     NTLM
     PackageStash
     PackageStashXS
+    ProcProcessTable
     Readonly
     RegexpCommon
     SysMemInfo
