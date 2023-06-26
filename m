From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] maintainers/team-list.nix: add tde
Date: Mon, 26 Jun 2023 15:11:14 +0000
Message-ID: <239953.patch.4bfc62340d79@nixpkgs.nixlore.dev>
In-Reply-To: <239953@nixpkgs.nixlore.dev>
References: <239953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239953/commits/4bfc62340d79e96124eb487791d40206d438ce7c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 000b1300ac46..d44f2401c410 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -950,6 +950,15 @@ with lib.maintainers; {
     enableFeatureFreezePing = true;
   };
 
+  tde = {
+    members = [
+      AndersonTorres
+    ];
+    scope = "Maintain the Trinity Desktop Environment.";
+    shortName = "tde";
+    enableFeatureFreezePing = true;
+  };
+
   tests = {
     members = [
       tfc
