From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] plasma-dialer: Add dependency on kirigami-addons
Date: Thu, 01 Dec 2022 03:32:29 +0000
Message-ID: <203865.patch.873f33ef2506@nixpkgs.nixlore.dev>
In-Reply-To: <203865@nixpkgs.nixlore.dev>
References: <203865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203865/commits/873f33ef250618369c265d3c006e473975923472
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/plasma-mobile/plasma-dialer.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/plasma-mobile/plasma-dialer.nix b/pkgs/applications/plasma-mobile/plasma-dialer.nix
index 6c453e3af706..1c2223e3c89f 100644
--- a/pkgs/applications/plasma-mobile/plasma-dialer.nix
+++ b/pkgs/applications/plasma-mobile/plasma-dialer.nix
@@ -10,6 +10,7 @@
 , kdbusaddons
 , ki18n
 , kio
+, kirigami-addons
 , kirigami2
 , knotifications
 , kpeople
@@ -44,6 +45,7 @@ mkDerivation rec {
     kdbusaddons
     ki18n
     kio
+    kirigami-addons
     kirigami2
     knotifications
     kpeople
