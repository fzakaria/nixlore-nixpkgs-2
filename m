From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add geospatial team
Date: Mon, 28 Nov 2022 21:11:14 +0000
Message-ID: <203513.patch.79716f55b9f2@nixpkgs.nixlore.dev>
In-Reply-To: <203513@nixpkgs.nixlore.dev>
References: <203513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203513/commits/79716f55b9f2c832c9837ab0c038a6911a6d4d35
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index da3e202b76e4..c75f9aa71773 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -265,6 +265,15 @@ with lib.maintainers; {
     shortName = "GCC";
   };
 
+  geospatial = {
+    members = [
+      imincik
+      sikmir
+    ];
+    scope = "Maintain geospatial packages.";
+    shortName = "Geospatial";
+  };
+
   golang = {
     members = [
       c00w
