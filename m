From: "1MachineElf" <1MachineElf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updated GitLab hash for portmod 2.1.0
Date: Sat, 06 Nov 2021 21:07:03 +0000
Message-ID: <144927.patch.884018a4fbe4@nixpkgs.nixlore.dev>
In-Reply-To: <144927@nixpkgs.nixlore.dev>
References: <144927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144927/commits/884018a4fbe4d4096addf3dec0bfdb743b933b74
X-GitHub-Login: 1MachineElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/portmod/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/portmod/default.nix b/pkgs/games/portmod/default.nix
index b677c63defeb..950179eaa6d7 100644
--- a/pkgs/games/portmod/default.nix
+++ b/pkgs/games/portmod/default.nix
@@ -3,13 +3,13 @@
   jre, makeWrapper, tr-patcher, tes3cmd, fetchpatch }:
 
 let
-  version = "2.0.3";
+  version = "2.1.0";
 
   src = fetchFromGitLab {
     owner = "portmod";
     repo = "Portmod";
     rev = "v${version}";
-    sha256 = "sha256-vMdyaI1Ps7bFoRvwdVNVG9vPFEiGb7CPvKEWfxiM128=";
+    sha256 = "0ca2jc0mrycz534fzmbb795sg42d7q38gjf6a36w7g38j410vwbg";
   };
 
   portmod-rust = rustPlatform.buildRustPackage rec {
