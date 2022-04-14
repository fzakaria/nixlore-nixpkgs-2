From: "Martin Elias" <melias122@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tvheadend: update dtv-scan-tables 2020-05-18 -> 2022-03-14
Date: Thu, 14 Apr 2022 11:20:15 +0000
Message-ID: <168620.patch.50a4ddf30409@nixpkgs.nixlore.dev>
In-Reply-To: <168620@nixpkgs.nixlore.dev>
References: <168620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168620/commits/50a4ddf30409fe0b8a570d0ddb31aadca322c40f
X-GitHub-Login: melias122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tvheadend/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/tvheadend/default.nix b/pkgs/servers/tvheadend/default.nix
index 23f4d4c66b3c..990ab27ed302 100644
--- a/pkgs/servers/tvheadend/default.nix
+++ b/pkgs/servers/tvheadend/default.nix
@@ -20,12 +20,12 @@ let
     let
       dtv-scan-tables = stdenv.mkDerivation {
         pname = "dtv-scan-tables";
-        version = "2020-05-18";
+        version = "2022-03-14";
         src = fetchFromGitHub {
           owner = "tvheadend";
           repo = "dtv-scan-tables";
-          rev = "e3138a506a064f6dfd0639d69f383e8e576609da";
-          sha256 = "19ac9ds3rfc2xrqcywsbd1iwcpv7vmql7gp01iikxkzcgm2g2b6w";
+          rev = "1cbadfff235047ff255730da0cebeea225602461";
+          sha256 = "11nlqpmp5vin3i8y30zniq3ysf4ny5gjbr2rwcjnyva5vxyjmzxv";
         };
         nativeBuildInputs = [ v4l-utils ];
         installFlags = [ "DATADIR=$(out)" ];
