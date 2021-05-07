From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gnustep.gorm: 1.2.26 -> 1.2.28
Date: Fri, 07 May 2021 17:36:02 +0000
Message-ID: <122057.patch.4ceb4858377a@nixpkgs.nixlore.dev>
In-Reply-To: <122057@nixpkgs.nixlore.dev>
References: <122057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122057/commits/4ceb4858377a8fe332d1f0d1c23c7ed2fa3e88f9
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnustep/gorm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnustep/gorm/default.nix b/pkgs/desktops/gnustep/gorm/default.nix
index bacb822c5ffa..6320d0d2ff28 100644
--- a/pkgs/desktops/gnustep/gorm/default.nix
+++ b/pkgs/desktops/gnustep/gorm/default.nix
@@ -1,11 +1,11 @@
 { fetchzip, base, back, gsmakeDerivation, gui }:
 gsmakeDerivation rec {
   pname = "gorm";
-  version = "1.2.26";
+  version = "1.2.28";
 
   src = fetchzip {
     url = "ftp://ftp.gnustep.org/pub/gnustep/dev-apps/gorm-${version}.tar.gz";
-    sha256 = "1j0n8rdwvp9082vgkw8w430gvljli04zclkxi9gpdr43nj97gwdf";
+    sha256 = "0n92xr16w0wnwfzh7i9xhsly61pyz9l9f615dp324a6r3444hn0z";
   };
   buildInputs = [ base back gui ];
 
