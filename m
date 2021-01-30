From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klog: 1.3.2 -> 1.4.5
Date: Sat, 30 Jan 2021 08:02:01 +0000
Message-ID: <111279.patch.30b213025e14@nixpkgs.nixlore.dev>
In-Reply-To: <111279@nixpkgs.nixlore.dev>
References: <111279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111279/commits/30b213025e145f560f30cd4674d2f3d97f8752aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/klog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/klog/default.nix b/pkgs/applications/radio/klog/default.nix
index 080011e167e6..cdd2f1043f6b 100644
--- a/pkgs/applications/radio/klog/default.nix
+++ b/pkgs/applications/radio/klog/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "klog";
-  version = "1.3.2";
+  version = "1.4.5";
 
   src = fetchurl {
     url = "https://download.savannah.nongnu.org/releases/klog/${pname}-${version}.tar.gz";
-    sha256 = "1d5x7rq0mgfrqws3q1y4z8wh2qa3gvsmd0ssf2yqgkyq3fhdrb5c";
+    sha256 = "sha256-aC96Tf9HszoR5N/YR6kx9qYT2Ypqw/pFUxyDUSsoZYU=";
   };
 
   nativeBuildInputs = [ pkg-config wrapQtAppsHook qmake qttools ];
