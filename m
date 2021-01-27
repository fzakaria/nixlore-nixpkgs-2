From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nb: 5.7.8 -> 6.10.1
Date: Wed, 27 Jan 2021 21:35:50 +0000
Message-ID: <110962.patch.25d6e2302d8e@nixpkgs.nixlore.dev>
In-Reply-To: <110962@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962/commits/25d6e2302d8e2784727a13e97e76cea5fd6d91c7
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: papojari <papojari-git.ovoid@aleeas.com>
---
 pkgs/tools/misc/nb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
index b2670c8fe008..08bdc3564000 100644
--- a/pkgs/tools/misc/nb/default.nix
+++ b/pkgs/tools/misc/nb/default.nix
@@ -2,14 +2,14 @@
 , bash, git
 }:
 stdenv.mkDerivation rec {
-  version = "5.7.8";
+  version = "6.10.1";
   pname = "nb";
 
   src = fetchFromGitHub {
     owner = "xwmx";
     repo = "nb";
     rev = version;
-    sha256 = "1sw09sgskzsn3dy4ipvl52hwh5k3cwqfhjnm7rmxbzcpfk3jm3sp";
+    sha256 = "00c0k12yc2vqx0am1mhcjbn7fh3dab2zixslyh1smzcww275rk59";
   };
 
   buildInputs = [ bash git ];
