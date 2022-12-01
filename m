From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] alligator: Add dependency on kirigami-addons
Date: Thu, 01 Dec 2022 03:32:24 +0000
Message-ID: <203865.patch.41092feabdea@nixpkgs.nixlore.dev>
In-Reply-To: <203865@nixpkgs.nixlore.dev>
References: <203865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203865/commits/41092feabdea3cd145e6b326a00e43b3fcfec9d1
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/plasma-mobile/alligator.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/plasma-mobile/alligator.nix b/pkgs/applications/plasma-mobile/alligator.nix
index b88c8e3c60ec..4470141af296 100644
--- a/pkgs/applications/plasma-mobile/alligator.nix
+++ b/pkgs/applications/plasma-mobile/alligator.nix
@@ -7,6 +7,7 @@
 , kconfig
 , kcoreaddons
 , ki18n
+, kirigami-addons
 , kirigami2
 , qtquickcontrols2
 , syndication
@@ -24,6 +25,7 @@ mkDerivation rec {
     kconfig
     kcoreaddons
     ki18n
+    kirigami-addons
     kirigami2
     qtquickcontrols2
     syndication
