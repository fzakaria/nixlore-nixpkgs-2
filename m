From: "peigongdsd" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modified: nixos/modules/system/boot/networkd.nix
Date: Fri, 19 Aug 2022 12:55:35 +0000
Message-ID: <187444.patch.506cb62c4e4d@nixpkgs.nixlore.dev>
In-Reply-To: <187444@nixpkgs.nixlore.dev>
References: <187444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187444/commits/506cb62c4e4d7c97d862665233fba55f894177e4
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index f85ca49b19c8..be6c534d5c0d 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -451,7 +451,7 @@ let
           "Multicast"
           "AllMulticast"
           "Unmanaged"
-	  "Group"
+          "Group"
           "RequiredForOnline"
           "RequiredFamilyForOnline"
           "ActivationPolicy"
@@ -464,8 +464,8 @@ let
         (assertValueOneOf "AllMulticast" boolValues)
         (assertValueOneOf "Promiscuous" boolValues)
         (assertValueOneOf "Unmanaged" boolValues)
-	(assertInt "Group")
-	(assertRange "Group" 0 2147483647)
+        (assertInt "Group")
+        (assertRange "Group" 0 2147483647)
         (assertValueOneOf "RequiredForOnline" (boolValues ++ [
           "missing"
           "off"
