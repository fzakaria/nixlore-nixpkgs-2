From: "Pawel Kruszewski" <kruszewsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timeular: 3.4.1 -> 3.5.1
Date: Wed, 21 Oct 2020 07:16:36 +0000
Message-ID: <101237.patch.1d2b283b0161@nixpkgs.nixlore.dev>
In-Reply-To: <101237@nixpkgs.nixlore.dev>
References: <101237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101237/commits/1d2b283b0161ff4bf89a7379597d26c3b0f4cad9
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/timeular/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/timeular/default.nix b/pkgs/applications/office/timeular/default.nix
index f0fc5c3738cc..bc6fc3176d8c 100644
--- a/pkgs/applications/office/timeular/default.nix
+++ b/pkgs/applications/office/timeular/default.nix
@@ -6,13 +6,15 @@
 }:
 
 let
-  version = "3.4.1";
+  version = "3.5.1";
   pname = "timeular";
   name = "${pname}-${version}";
+
   src = fetchurl {
     url = "https://s3.amazonaws.com/timeular-desktop-packages/linux/production/Timeular-${version}.AppImage";
-    sha256 = "1s5jjdl1nzq9yd582lqs904yl10mp0s25897zmifmcbw1vz38bar";
+    sha256 = "1cdc81r901m3b1ns323dbp5skgj6kib63nlyxg20xr1isag883cx";
   };
+
   appimageContents = appimageTools.extractType2 {
     inherit name src;
   };
