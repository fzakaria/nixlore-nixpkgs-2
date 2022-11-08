From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enable QHY
Date: Tue, 08 Nov 2022 02:33:50 +0000
Message-ID: <200130.patch.b492e8b9e0f7@nixpkgs.nixlore.dev>
In-Reply-To: <200130@nixpkgs.nixlore.dev>
References: <200130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200130/commits/b492e8b9e0f734c838e8375c8562e17528b1c94c
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enable QHY camera drivers
---
 .../libraries/science/astronomy/indilib/indi-3rdparty.nix        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index c4faadd2a5eb..535c76d7a698 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals (!withFirmware) [
     "-DWITH_APOGEE=off"
     "-DWITH_DSI=off"
-    "-DWITH_QHY=off"
     "-DWITH_ARMADILLO=off"
     "-DWITH_FISHCAMP=off"
     "-DWITH_SBIG=off"
