From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add lumina team
Date: Thu, 14 Apr 2022 13:30:11 +0000
Message-ID: <168633.patch.169468fe6583@nixpkgs.nixlore.dev>
In-Reply-To: <168633@nixpkgs.nixlore.dev>
References: <168633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168633/commits/169468fe658369a9e05ee65b6dababe808eaff91
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7d12a82d4921..dd64114d8ab6 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -343,6 +343,18 @@ with lib.maintainers; {
     shortName = "Linux Kernel";
   };
 
+  lumina = {
+    members = [
+      romildo
+    ];
+    githubTeams = [
+      "lumina"
+    ];
+    scope = "Maintain lumina desktop environment and related packages.";
+    shortName = "Lumina";
+    enableFeatureFreezePing = true;
+  };
+
   marketing = {
     members = [
       garbas
