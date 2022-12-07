From: "laairoy" <laairoy@yahoo.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vivaldi-ffmepg-codecs: 104.0.5112.101 -> 108.0.5359.71
Date: Wed, 07 Dec 2022 17:26:58 +0000
Message-ID: <205022.patch.35141e0bb453@nixpkgs.nixlore.dev>
In-Reply-To: <205022@nixpkgs.nixlore.dev>
References: <205022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205022/commits/35141e0bb453e9433725b56916186e1ab3ec70c8
X-GitHub-Login: laairoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/vivaldi/ffmpeg-codecs.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
index b5c9cd02e792..1ceb6b6622ff 100644
--- a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "chromium-codecs-ffmpeg-extra";
-  version = "104.0.5112.101";
+  version = "108.0.5359.71";
 
   src = fetchurl {
-    url = "https://launchpadlibrarian.net/618703258/${pname}_${version}-0ubuntu0.18.04.1_amd64.deb";
-    sha256 = "sha256-V+zqLhI8L/8ssxSR6S2v4gUAtoK3fB8Fi9bajBFEauU=";
+    url = "https://launchpadlibrarian.net/637033261/${pname}_${version}-0ubuntu0.18.04.5_amd64.deb";
+    sha256 = "sha256-nN4rvvHF3/cGIbGvskZ2IBrYJNa+k5h5aXXbSHgvqx4=";
   };
 
   buildInputs = [ dpkg ];
