From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] elisa: use libvlc
Date: Sat, 26 Sep 2020 10:47:35 +0000
Message-ID: <98846.patch.c3d08d652df1@nixpkgs.nixlore.dev>
In-Reply-To: <98846@nixpkgs.nixlore.dev>
References: <98846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98846/commits/c3d08d652df1b5adc71f91a56065a709b089974e
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/elisa.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/elisa.nix b/pkgs/applications/kde/elisa.nix
index a2bfa88f8127..bd2cd529473e 100644
--- a/pkgs/applications/kde/elisa.nix
+++ b/pkgs/applications/kde/elisa.nix
@@ -14,13 +14,13 @@
 , kinit
 , kirigami2
 , baloo
-, vlc
+, libvlc
 }:
 
 mkDerivation rec {
   name = "elisa";
 
-  buildInputs = [ vlc ];
+  buildInputs = [ libvlc ];
 
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
 
