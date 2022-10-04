From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list.nix: add lua team
Date: Tue, 04 Oct 2022 20:48:28 +0000
Message-ID: <194486.patch.009f592c8c97@nixpkgs.nixlore.dev>
In-Reply-To: <194486@nixpkgs.nixlore.dev>
References: <194486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194486/commits/009f592c8c97419866ea7ff4d4b15c6d414e9477
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9c855b92499f..a43b3eb41412 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -384,6 +384,15 @@ with lib.maintainers; {
     shortName = "Lumiguide employees";
   };
 
+  lua = {
+    githubTeams = [
+      "lua"
+    ];
+    scope = "Maintain the lua ecosystem.";
+    shortName = "lua";
+    enableFeatureFreezePing = true;
+  };
+
   lumina = {
     members = [
       romildo
