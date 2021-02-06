From: "Daniel Wilson-Thomas" <daniel@mojotech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/dunst: refactor indentation
Date: Sat, 06 Feb 2021 06:14:53 +0000
Message-ID: <112100.patch.e84e7bb030fe@nixpkgs.nixlore.dev>
In-Reply-To: <112100@nixpkgs.nixlore.dev>
References: <112100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112100/commits/e84e7bb030fe96e9499db7a8e90e5ab6f9eb9bdc
X-GitHub-Login: RocketPuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/dunst.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/dunst.nix b/nixos/modules/services/x11/dunst.nix
index 13aca632c53d..f806f2acd59d 100644
--- a/nixos/modules/services/x11/dunst.nix
+++ b/nixos/modules/services/x11/dunst.nix
@@ -3,11 +3,11 @@
 with lib;
 
 let
-   cfg = config.services.dunst;
-   reservedSections = [
-     "global" "experimental" "frame" "shortcuts"
-     "urgency_low" "urgency_normal" "urgency_critical"
-   ];
+  cfg = config.services.dunst;
+  reservedSections = [
+    "global" "experimental" "frame" "shortcuts"
+    "urgency_low" "urgency_normal" "urgency_critical"
+  ];
 in {
 
 options.services.dunst = {
