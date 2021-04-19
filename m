From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teams: add cole-h to the determinatesystems team
Date: Mon, 19 Apr 2021 22:01:00 +0000
Message-ID: <119906.patch.777286310b56@nixpkgs.nixlore.dev>
In-Reply-To: <119906@nixpkgs.nixlore.dev>
References: <119906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119906/commits/777286310b5671ecfd17e43068301bf8ec391f1e
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index f4a21c95eb00..cb30b2e01380 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -59,6 +59,7 @@ with lib.maintainers; {
   determinatesystems = {
     # Verify additions to this team with at least one already existing member of the team.
     members = [
+      cole-h
       grahamc
     ];
     scope = "Group registration for packages maintained by Determinate Systems.";
