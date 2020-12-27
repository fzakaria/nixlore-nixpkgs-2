From: "Michael Lingelbach" <m.j.lbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neochat: re-add kitemmodels and qtgraphicaleffects to build inputs for non-nixos systems
Date: Sun, 27 Dec 2020 22:59:58 +0000
Message-ID: <107765.patch.333e69648f7c@nixpkgs.nixlore.dev>
In-Reply-To: <107765@nixpkgs.nixlore.dev>
References: <107765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107765/commits/333e69648f7c5475908bfce6471c03680860a0df
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/neochat/default.nix         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/neochat/default.nix b/pkgs/applications/networking/instant-messengers/neochat/default.nix
index 39a298b122d8..f720f56e6ae1 100644
--- a/pkgs/applications/networking/instant-messengers/neochat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/neochat/default.nix
@@ -7,6 +7,7 @@
 , qttools
 , qtquickcontrols2
 , qtmultimedia
+, qtgraphicaleffects
 , qtkeychain
 , libpulseaudio
 , olm
@@ -14,6 +15,7 @@
 , cmark
 , extra-cmake-modules
 , kirigami2
+, kitemmodels
 , ki18n
 , knotifications
 , kdbusaddons
@@ -40,10 +42,12 @@ mkDerivation rec {
     qtkeychain
     qtquickcontrols2
     qtmultimedia
+    qtgraphicaleffects
     olm
     libsecret
     cmark
     kirigami2
+    kitemmodels
     ki18n
     knotifications
     kdbusaddons
