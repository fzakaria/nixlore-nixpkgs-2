From: "Krisztian Szabo" <krisztian@deep-impact.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libharu: 2.4.0 -> 2.4.3
Date: Sat, 26 Nov 2022 12:25:24 +0000
Message-ID: <203050.patch.cb5b8563a37c@nixpkgs.nixlore.dev>
In-Reply-To: <203050@nixpkgs.nixlore.dev>
References: <203050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203050/commits/cb5b8563a37c6027e6516328365e087a4779e51c
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libharu/libharu/releases/tag/v2.4.3

Fixes build of `hyp2mat` for ZHF (raccoon NixOS 22.11 - Zero Hydra Failures #199919) at #ZurichZHF :)
---
 pkgs/development/libraries/libharu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libharu/default.nix b/pkgs/development/libraries/libharu/default.nix
index 5860d557407e..35a52c0ba54c 100644
--- a/pkgs/development/libraries/libharu/default.nix
+++ b/pkgs/development/libraries/libharu/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libharu";
-  version = "2.4.0";
+  version = "2.4.3";
 
   src = fetchFromGitHub {
     owner = "libharu";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-85o9pb2zJVYbM0SHxCNgJuDkcsHuFuwFe6B6xivoUUg=";
+    sha256 = "v8eD1ZEFQFA7ceWOgOmq7hP0ZMPfxjdAp7ov4PBPaAE=";
   };
 
   nativeBuildInputs = [ cmake ];
