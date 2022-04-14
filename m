From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add lxqt team
Date: Thu, 14 Apr 2022 14:00:42 +0000
Message-ID: <168637.patch.2addb8a587a3@nixpkgs.nixlore.dev>
In-Reply-To: <168637@nixpkgs.nixlore.dev>
References: <168637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168637/commits/2addb8a587a3dc391c656b7310e8b08c41769ac7
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9b9b4bd6b2c9..26f0f1d48d46 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -367,6 +367,18 @@ with lib.maintainers; {
     enableFeatureFreezePing = true;
   };
 
+  lxqt = {
+    members = [
+      romildo
+    ];
+    githubTeams = [
+      "lxqt"
+    ];
+    scope = "Maintain LXQt desktop environment and related packages.";
+    shortName = "LXQt";
+    enableFeatureFreezePing = true;
+  };
+
   marketing = {
     members = [
       garbas
