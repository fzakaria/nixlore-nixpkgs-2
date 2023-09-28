From: "Johann Wagner" <johann.wagner@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add wdz team
Date: Thu, 28 Sep 2023 10:45:14 +0000
Message-ID: <257819.patch.66f07196b0d5@nixpkgs.nixlore.dev>
In-Reply-To: <257819@nixpkgs.nixlore.dev>
References: <257819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257819/commits/66f07196b0d5ca13d11d8efa60c0a4ffa2d8f376
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31f505551118c5629612e4854bd3dbe7bcb08991)
---
 maintainers/team-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 81a148030d00..f6bc11915e20 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -838,6 +838,18 @@ with lib.maintainers; {
     shortName = "Vim/Neovim";
   };
 
+  wdz = {
+    members = [
+      n0emis
+      netali
+      vidister
+      johannwagner
+      yuka
+    ];
+    scope = "Group registration for WDZ GmbH team members who collectively maintain packages.";
+    shortName = "WDZ GmbH";
+  };
+
   xfce = {
     members = [
       bobby285271
