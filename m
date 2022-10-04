From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list.nix: add neovim team
Date: Tue, 04 Oct 2022 21:06:22 +0000
Message-ID: <194487.patch.a25c813c685e@nixpkgs.nixlore.dev>
In-Reply-To: <194487@nixpkgs.nixlore.dev>
References: <194487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194487/commits/a25c813c685e8ca4df9ea5d0a415337f7b61fe35
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index a43b3eb41412..efc96e4494a2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -459,6 +459,15 @@ with lib.maintainers; {
     shortName = "Mobile";
   };
 
+  neovim = {
+    githubTeams = [
+      "neovim"
+    ];
+    scope = "Maintain the neovim ecosystem.";
+    shortName = "Neovim ecosystem";
+    enableFeatureFreezePing = true;
+  };
+
   nix = {
     members = [
       Profpatsch
