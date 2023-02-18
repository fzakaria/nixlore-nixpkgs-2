From: "Matthew Wraith" <matthew.wraith@bitnomial.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add wraithm
Date: Sat, 18 Feb 2023 02:22:46 +0000
Message-ID: <216905.patch.92b71b5be970@nixpkgs.nixlore.dev>
In-Reply-To: <216905@nixpkgs.nixlore.dev>
References: <216905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216905/commits/92b71b5be970528ad5ad0d4c57abcba1da4c8b94
X-GitHub-Login: wraithm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                         | 6 ++++++
 maintainers/team-list.nix                               | 1 +
 pkgs/servers/monitoring/grafana-dash-n-grab/default.nix | 2 +-
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 04658beb7f81..254e50c75c4c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15983,6 +15983,12 @@
     github = "wr0belj";
     githubId = 40501814;
   };
+  wraithm = {
+    name = "Matthew Wraith";
+    email = "wraithm@gmail.com";
+    github = "wraithm";
+    githubId = 1512913;
+  };
   wrmilling = {
     name = "Winston R. Milling";
     email = "Winston@Milli.ng";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4d338675c654..4b3c0176910f 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -81,6 +81,7 @@ with lib.maintainers; {
     # Verify additions to this team with at least one already existing member of the team.
     members = [
       cdepillabout
+      wraithm
     ];
     scope = "Group registration for packages maintained by Bitnomial.";
     shortName = "Bitnomial employees";
diff --git a/pkgs/servers/monitoring/grafana-dash-n-grab/default.nix b/pkgs/servers/monitoring/grafana-dash-n-grab/default.nix
index f3f25370f30e..ac9ec9f02d7b 100644
--- a/pkgs/servers/monitoring/grafana-dash-n-grab/default.nix
+++ b/pkgs/servers/monitoring/grafana-dash-n-grab/default.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
     description = "Grafana Dash-n-Grab (gdg) -- backup and restore Grafana dashboards, datasources, and other entities";
     license = licenses.bsd3;
     homepage = "https://github.com/esnet/gdg";
-    maintainers = with maintainers; [ wraithm ] ++ teams.bitnomial.members;
+    maintainers = with maintainers; teams.bitnomial.members;
     platforms = platforms.unix;
     mainProgram = "gdg";
     changelog =
