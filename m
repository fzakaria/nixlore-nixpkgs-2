From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] holochain-launcher: bump to beta-2 0.11.2
Date: Wed, 20 Sep 2023 17:43:54 +0000
Message-ID: <256336.patch.2ed3752ef58f@nixpkgs.nixlore.dev>
In-Reply-To: <256336@nixpkgs.nixlore.dev>
References: <256336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256336/commits/2ed3752ef58fb30db86e11ac5e40f508f1545a5e
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/holochain-launcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/holochain-launcher/default.nix b/pkgs/applications/misc/holochain-launcher/default.nix
index a1dcf8501a2e..16c822ba3d4e 100644
--- a/pkgs/applications/misc/holochain-launcher/default.nix
+++ b/pkgs/applications/misc/holochain-launcher/default.nix
@@ -14,12 +14,12 @@
 
 stdenv.mkDerivation rec {
   name = "holochain-launcher";
-  version = "0.11.1";
+  version = "0.11.2";
   prerelease = "beta-2";
 
   src = fetchurl {
     url = "https://github.com/holochain/launcher/releases/download/v${version}/holochain-launcher-${prerelease}_${version}_amd64.deb";
-    sha256 = "sha256-vRRocKejjw3eSr4gNQ5EjxlSCycaATkTuzEgJUXioNU=";
+    sha256 = "sha256-6j3eHsJoYd0OoiDbYM4S3fDXz0+KhVBe5nm68VFbKp0=";
   };
 
   nativeBuildInputs = [
