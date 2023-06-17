From: "pongo1231" <pongo1999712@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrobox: 1.4.2.1 -> 1.5.0
Date: Sat, 17 Jun 2023 18:09:05 +0000
Message-ID: <238310.patch.e189abd8b392@nixpkgs.nixlore.dev>
In-Reply-To: <238310@nixpkgs.nixlore.dev>
References: <238310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238310/commits/e189abd8b392763f50745a325b8abb1d29ea2b5b
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/distrobox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
index fda676ca0043..b3174cbe54ff 100644
--- a/pkgs/applications/virtualization/distrobox/default.nix
+++ b/pkgs/applications/virtualization/distrobox/default.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "distrobox";
-  version = "1.4.2.1";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "89luca89";
     repo = pname;
     rev = version;
-    sha256 = "sha256-s3lq1Xr2y29cmyT1nY5/amiDA9dNfyGaMtjTvUINSD8=";
+    sha256 = "sha256-6VsQLouK9gwBwbTdprtOgcBKJ0VD8pC/h49AcjS4F3U=";
   };
 
   dontConfigure = true;
