From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.thunar: 1.8.15 -> 1.8.17
Date: Thu, 13 May 2021 22:09:58 +0000
Message-ID: <122907.patch.52e613ec1191@nixpkgs.nixlore.dev>
In-Reply-To: <122907@nixpkgs.nixlore.dev>
References: <122907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122907/commits/52e613ec11913ae0f877da0c97bb42948283260a
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to version that fixes the thunar CVE https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2021-32563
---
 pkgs/desktops/xfce/core/thunar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
index 00da58f6628b..0c7c9a3c6b15 100644
--- a/pkgs/desktops/xfce/core/thunar/default.nix
+++ b/pkgs/desktops/xfce/core/thunar/default.nix
@@ -21,9 +21,9 @@
 let unwrapped = mkXfceDerivation {
   category = "xfce";
   pname = "thunar";
-  version = "1.8.15";
+  version = "1.8.17";
 
-  sha256 = "1y9d88i0kwl7ak4d65gy3qf4bpkiyaqxd4g6px3v1ykf274k8al8";
+  sha256 = "1z2ld67ybrnnh0s0b1clr33c7r3w3w4kg3f5xn1wiflgjgwhmabv";
 
   nativeBuildInputs = [
     docbook_xsl
