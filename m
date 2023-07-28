From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: teams.deshaw: update members
Date: Fri, 28 Jul 2023 16:46:50 +0000
Message-ID: <245907.patch.8821dc9535bc@nixpkgs.nixlore.dev>
In-Reply-To: <245907@nixpkgs.nixlore.dev>
References: <245907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245907/commits/8821dc9535bcb4daf3a334429df91324594130e7
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 5c0f0373d206..c0b8e88727fc 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -193,10 +193,11 @@ with lib.maintainers; {
   deshaw = {
     # Verify additions to this team with at least one already existing member of the team.
     members = [
-      limeytexan
+      de11n
+      invokes-su
     ];
     scope = "Group registration for D. E. Shaw employees who collectively maintain packages.";
-    shortName = "Shaw employees";
+    shortName = "D. E. Shaw employees";
   };
 
   determinatesystems = {
