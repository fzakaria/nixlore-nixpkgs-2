From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librelp: 1.12.0 -> 1.15.0
Date: Sat, 05 Dec 2026 11:27:41 +0000
Message-ID: <597896.patch.247221250cab@nixpkgs.nixlore.dev>
In-Reply-To: <597896@nixpkgs.nixlore.dev>
References: <597896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597896/commits/247221250cab2897f0f31ea2ea1fe90a00ed45be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205112741.QCMB4aplfGl-2eRZi22sV3TE_zjVXrVFQgUNu7ozy5Q@z>

---
 pkgs/by-name/li/librelp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librelp/package.nix b/pkgs/by-name/li/librelp/package.nix
index c8fb20a39c18..7749f40067fb 100644
--- a/pkgs/by-name/li/librelp/package.nix
+++ b/pkgs/by-name/li/librelp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librelp";
-  version = "1.12.0";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "rsyslog";
     repo = "librelp";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-VWW5EM1INxBACoQsIN+mxsJjUKDFbfh2mqdvB/3W6Xw=";
+    sha256 = "sha256-O/7rzB5tnVH9ujk2q7FD2+ovAaiJ7OJ+WeuHGV7UJI8=";
   };
 
   nativeBuildInputs = [
