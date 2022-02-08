From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apparmor: Fix typo in comment
Date: Tue, 08 Feb 2022 14:46:51 +0000
Message-ID: <158630.patch.fa9510eae19f@nixpkgs.nixlore.dev>
In-Reply-To: <158630@nixpkgs.nixlore.dev>
References: <158630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158630/commits/fa9510eae19fa642460c20e57ec77747998969ee
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/apparmor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index 8e95c44f95cd..6ced6dc8840f 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -307,7 +307,7 @@ let
   # Generate generic AppArmor rules in a file,
   # from the closure of given rootPaths.
   # To be included in an AppArmor profile like so:
-  # include "$(apparmorRulesFromClosure {} [pkgs.hello]}"
+  # include "${apparmorRulesFromClosure {} [pkgs.hello]}"
   apparmorRulesFromClosure =
     { # The store path of the derivation is given in $path
       additionalRules ? []
