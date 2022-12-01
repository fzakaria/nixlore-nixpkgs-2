From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] neochat: Add dependency on kirigami-addons
Date: Thu, 01 Dec 2022 03:32:28 +0000
Message-ID: <203865.patch.f48809f11039@nixpkgs.nixlore.dev>
In-Reply-To: <203865@nixpkgs.nixlore.dev>
References: <203865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203865/commits/f48809f11039595a3150918f566723f001920c5f
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/plasma-mobile/neochat.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/plasma-mobile/neochat.nix b/pkgs/applications/plasma-mobile/neochat.nix
index 2ff22144780e..2f655d5a9e09 100644
--- a/pkgs/applications/plasma-mobile/neochat.nix
+++ b/pkgs/applications/plasma-mobile/neochat.nix
@@ -12,6 +12,7 @@
 , kdbusaddons
 , ki18n
 , kio
+, kirigami-addons
 , kirigami2
 , kitemmodels
 , knotifications
@@ -47,6 +48,7 @@ gcc11Stdenv.mkDerivation rec {
     kdbusaddons
     kio
     ki18n
+    kirigami-addons
     kirigami2
     kitemmodels
     knotifications
