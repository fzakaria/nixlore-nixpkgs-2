From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt-policykit: add required polkit buildinput
Date: Wed, 10 Mar 2021 18:17:54 +0000
Message-ID: <115803.patch.af0584a82c2e@nixpkgs.nixlore.dev>
In-Reply-To: <115803@nixpkgs.nixlore.dev>
References: <115803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115803/commits/af0584a82c2eb876392133f0408db3777d0c981b
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/lxqt-policykit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/lxqt/lxqt-policykit/default.nix b/pkgs/desktops/lxqt/lxqt-policykit/default.nix
index fc4378d861cc..a5febfade143 100644
--- a/pkgs/desktops/lxqt/lxqt-policykit/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-policykit/default.nix
@@ -9,6 +9,7 @@
 , qtx11extras
 , qtsvg
 , polkit-qt
+, polkit
 , kwindowsystem
 , liblxqt
 , libqtxdg
@@ -43,6 +44,7 @@ mkDerivation rec {
     liblxqt
     libqtxdg
     pcre
+    polkit
   ];
 
   passthru.updateScript = lxqtUpdateScript { inherit pname version src; };
