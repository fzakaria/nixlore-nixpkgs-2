From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vladimir.cunat@nic.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bpftools: revert version to the one that's fully rebuilt
Date: Sun, 18 Sep 2022 06:30:43 +0000
Message-ID: <191746.patch.192b63e2250c@nixpkgs.nixlore.dev>
In-Reply-To: <191746@nixpkgs.nixlore.dev>
References: <191746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191746/commits/192b63e2250cf015e3c0cb86f271b9732333fe31
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's before 9f80f6bfa96d (PR #191364).
---
 pkgs/os-specific/linux/bpftools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/bpftools/default.nix b/pkgs/os-specific/linux/bpftools/default.nix
index b042654fede1..640ab5f76a96 100644
--- a/pkgs/os-specific/linux/bpftools/default.nix
+++ b/pkgs/os-specific/linux/bpftools/default.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bpftools";
-  version = "5.19.9";
+  version = "5.19.8";
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v5.x/linux-${version}.tar.xz";
-    sha256 = "0dvzjbyknzlx4ndz77fsm6v28fj2chxbq1z85fbc3bckcscbbm8a";
+    sha256 = "1kl7fifsa6vsm34xg3kd2svhx18n771hfj67nhwnlalmb9whhqv1";
   };
 
   nativeBuildInputs = [ python3 bison flex ];
