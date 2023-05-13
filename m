From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalonia-ilspy: openssl_1_1 -> openssl
Date: Sat, 13 May 2023 08:08:44 +0000
Message-ID: <231623.patch.f64975ab42b6@nixpkgs.nixlore.dev>
In-Reply-To: <231623@nixpkgs.nixlore.dev>
References: <231623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231623/commits/f64975ab42b69d0c0a810f21090b75f61d68e45e
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/avalonia-ilspy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 91c584762d89..f508cf566182 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -10,7 +10,7 @@
 , libkrb5
 , zlib
 , fontconfig
-, openssl_1_1
+, openssl
 , libX11
 , libICE
 , libSM
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   ];
 
   libraryPath = lib.makeLibraryPath [
-    openssl_1_1
+    openssl
     libX11
     libICE
     libSM
