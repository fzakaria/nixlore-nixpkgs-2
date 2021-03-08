From: "Andy Chun @noneucat" <andy@lolc.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ethminer: 0.18.0 -> 0.19.0
Date: Mon, 08 Mar 2021 04:35:34 +0000
Message-ID: <115379.patch.3fcdf4ed14d4@nixpkgs.nixlore.dev>
In-Reply-To: <115379@nixpkgs.nixlore.dev>
References: <115379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115379/commits/3fcdf4ed14d489fa1e96021b037a9910a916535b
X-GitHub-Login: DarthPJB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ethminer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
index 0d22e4fa20ce..78bb5aacb3f6 100644
--- a/pkgs/tools/misc/ethminer/default.nix
+++ b/pkgs/tools/misc/ethminer/default.nix
@@ -23,14 +23,14 @@ let stdenv = clangStdenv;
 
 in stdenv.mkDerivation rec {
   pname = "ethminer";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src =
     fetchFromGitHub {
       owner = "ethereum-mining";
       repo = "ethminer";
       rev = "v${version}";
-      sha256 = "10b6s35axmx8kyzn2vid6l5nnzcaf4nkk7f5f7lg3cizv6lsj707";
+      sha256 = "1kyff3vx2r4hjpqah9qk99z6dwz7nsnbnhhl6a76mdhjmgp1q646";
       fetchSubmodules = true;
     };
 
