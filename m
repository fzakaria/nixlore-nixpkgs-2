From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] appflowy: 0.1.5 -> 0.1.6
Date: Mon, 12 Jun 2023 09:14:05 +0000
Message-ID: <237319.patch.d84ed53fcecb@nixpkgs.nixlore.dev>
In-Reply-To: <237319@nixpkgs.nixlore.dev>
References: <237319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237319/commits/d84ed53fcecbec3f397be1f08082ecd32577cedd
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/appflowy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
index 2e61b0ef3e72..e3824e2216a2 100644
--- a/pkgs/applications/office/appflowy/default.nix
+++ b/pkgs/applications/office/appflowy/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "appflowy";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${version}/AppFlowy_x86_64-unknown-linux-gnu_ubuntu-20.04.tar.gz";
-    sha256 = "sha256-fuA3/suJ9F3mHtNAxlefFGLX0+PHgFZpQycPpxztsPI=";
+    sha256 = "sha256-ty23D3xAZpDh9VvjEG4LzPGy6aQ0EbGXUkb5RtK+ldk=";
     stripRoot = false;
   };
 
