From: "iagocq" <18238046+iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srsran: add zeromq dependency
Date: Mon, 25 Jul 2022 00:26:02 +0000
Message-ID: <182752.patch.3d540df2d14a@nixpkgs.nixlore.dev>
In-Reply-To: <182752@nixpkgs.nixlore.dev>
References: <182752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182752/commits/3d540df2d14aec60379868ad8f7470da1a53c4d4
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Necessary to use zeromq sources and sinks as virtual radios
---
 pkgs/applications/radio/srsran/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/radio/srsran/default.nix b/pkgs/applications/radio/srsran/default.nix
index dc7ae777df71..f9a1c5fbbe67 100644
--- a/pkgs/applications/radio/srsran/default.nix
+++ b/pkgs/applications/radio/srsran/default.nix
@@ -12,6 +12,7 @@
 , uhd
 , soapysdr
 , libbladeRF
+, zeromq
 }:
 
 stdenv.mkDerivation rec {
@@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
     uhd
     soapysdr
     libbladeRF
+    zeromq
   ];
 
   meta = with lib; {
