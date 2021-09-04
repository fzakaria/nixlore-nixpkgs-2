From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] telescope:0.4.1 -> 0.5.1
Date: Sat, 04 Sep 2021 08:30:49 +0000
Message-ID: <136665.patch.b17e26498fd8@nixpkgs.nixlore.dev>
In-Reply-To: <136665@nixpkgs.nixlore.dev>
References: <136665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136665/commits/b17e26498fd8ef2327b39acefb8c336bd01ed298
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/telescope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/telescope/default.nix b/pkgs/applications/networking/browsers/telescope/default.nix
index a6762e255f43..b3e0c9420606 100644
--- a/pkgs/applications/networking/browsers/telescope/default.nix
+++ b/pkgs/applications/networking/browsers/telescope/default.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "telescope";
-  version = "0.4.1";
+  version = "0.5.1";
 
   src = fetchurl {
     url = "https://github.com/omar-polo/telescope/releases/download/${version}/telescope-${version}.tar.gz";
-    sha256 = "086zps4nslv5isfw1b5gvms7vp3fglm7x1a6ks0h0wxarzj350bl";
+    sha256 = "1fgv7gg2lwrjcihq6mkraqm10a6a7h430ikrjpcwfcpv1gvj8ckz";
   };
 
   nativeBuildInputs = [
