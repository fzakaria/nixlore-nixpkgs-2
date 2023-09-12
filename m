From: "Johann Wagner" <johann.wagner@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add wdz team
Date: Tue, 12 Sep 2023 13:24:22 +0000
Message-ID: <254753.patch.29f98096117b@nixpkgs.nixlore.dev>
In-Reply-To: <254753@nixpkgs.nixlore.dev>
References: <254753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254753/commits/29f98096117b2f55055c83cd21f1d42fa5af4415
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 8e92004148ba..c83f1101b525 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -918,6 +918,18 @@ with lib.maintainers; {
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
