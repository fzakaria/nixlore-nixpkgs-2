From: "pulsation" <philippe.sam-long@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quisk: 4.1.72 -> 4.1.73
Date: Thu, 12 Nov 2020 17:58:25 +0000
Message-ID: <103630.patch.ce815fae50d3@nixpkgs.nixlore.dev>
In-Reply-To: <103630@nixpkgs.nixlore.dev>
References: <103630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103630/commits/ce815fae50d33d13c3600fd596937860015af3eb
X-GitHub-Login: pulsation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/quisk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/quisk/default.nix b/pkgs/applications/radio/quisk/default.nix
index 1a032554e193..86edfadcce11 100644
--- a/pkgs/applications/radio/quisk/default.nix
+++ b/pkgs/applications/radio/quisk/default.nix
@@ -3,11 +3,11 @@
 
 python38Packages.buildPythonApplication rec {
   pname = "quisk";
-  version = "4.1.72";
+  version = "4.1.73";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0qw00b9d0l3ysdrmd3nr5a2zlwg9ygdil7krnk2gjp5g8bb778k7";
+    sha256 = "37dfb02a32341025c086b07d66ddf1608d4ee1ae1c62fb51f87c97662f13e0d8";
   };
 
   buildInputs = [ fftw alsaLib pulseaudio ];
