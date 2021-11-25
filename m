From: =?utf-8?q?Adrian_Lucr=C3=A8ce_C=C3=A9leste?= <adrian.lucrece.celeste@ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: 2.15.1 -> 2.16.1
Date: Thu, 25 Nov 2021 03:00:01 +0000
Message-ID: <147325.patch.99e6f8e96f12@nixpkgs.nixlore.dev>
In-Reply-To: <147325@nixpkgs.nixlore.dev>
References: <147325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147325/commits/99e6f8e96f12f612b12d8e3df971c6272c522dc1
X-GitHub-Login: AdrianKoshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/openvswitch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
index e2346cca95c7..1b44c2ec2849 100644
--- a/pkgs/os-specific/linux/openvswitch/default.nix
+++ b/pkgs/os-specific/linux/openvswitch/default.nix
@@ -8,12 +8,12 @@ let
   _kernel = kernel;
   pythonEnv = python3.withPackages (ps: with ps; [ six ]);
 in stdenv.mkDerivation rec {
-  version = "2.15.1";
+  version = "2.16.1";
   pname = "openvswitch";
 
   src = fetchurl {
     url = "https://www.openvswitch.org/releases/${pname}-${version}.tar.gz";
-    sha256 = "0vgijwycf3wvzv9v811jrfr5rlwmihlxwpf16spl6k9n6zaswysw";
+    sha256 = "71edc06ce07fbde47b45b9de52da18a475f8c45da6e08cd673797a69f80513f4";
   };
 
   kernel = optional (_kernel != null) _kernel.dev;
