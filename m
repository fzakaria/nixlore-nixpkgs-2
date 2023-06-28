From: "iliana etaoin" <iliana@buttslol.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] utm: correct license metadata
Date: Wed, 28 Jun 2023 03:44:34 +0000
Message-ID: <240257.patch.8e669c6d1a87@nixpkgs.nixlore.dev>
In-Reply-To: <240257@nixpkgs.nixlore.dev>
References: <240257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240257/commits/8e669c6d1a87ef606d207425be2b4052bcde0095
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/utmapp/UTM/blob/v4.2.5/LICENSE
---
 pkgs/os-specific/darwin/utm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/utm/default.nix b/pkgs/os-specific/darwin/utm/default.nix
index d763414f97c0..2a9879085b0c 100644
--- a/pkgs/os-specific/darwin/utm/default.nix
+++ b/pkgs/os-specific/darwin/utm/default.nix
@@ -59,7 +59,7 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://mac.getutm.app/";
     changelog = "https://github.com/utmapp/${pname}/releases/tag/v${version}";
     mainProgram = "UTM";
-    license = licenses.apsl20;
+    license = licenses.asl20;
     platforms = platforms.darwin; # 11.3 is the minimum supported version as of UTM 4.
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ rrbutani ];
