From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] maintainers/team-list: Add team gitlab
Date: Sat, 20 May 2023 20:39:34 +0000
Message-ID: <233091.patch.3db7a3ab006a@nixpkgs.nixlore.dev>
In-Reply-To: <233091@nixpkgs.nixlore.dev>
References: <233091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233091/commits/3db7a3ab006a891f226f36a77d9d3c553d5e7e06
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index cbf4b0dc480d..93ac8f8a56c0 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -297,6 +297,18 @@ with lib.maintainers; {
     shortName = "Geospatial";
   };
 
+  gitlab = {
+    members = [
+      globin
+      krav
+      talyz
+      yayayayaka
+      yuka
+    ];
+    scope = "Maintain gitlab packages.";
+    shortName = "gitlab";
+  };
+
   golang = {
     members = [
       kalbasit
