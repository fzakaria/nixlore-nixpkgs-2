From: "Leandro Reina" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers/teams: add ororatech
Date: Wed, 16 Aug 2023 11:40:55 +0000
Message-ID: <249520.patch.17e05cd1f2d8@nixpkgs.nixlore.dev>
In-Reply-To: <249520@nixpkgs.nixlore.dev>
References: <249520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249520/commits/17e05cd1f2d8efebb32e569b44c4e9e3bd7cbefc
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 859eaf9e60a7..929edd401e55 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -668,6 +668,14 @@ with lib.maintainers; {
     shortName = "OpenStack";
   };
 
+  ororatech = {
+    # email: nixdevs@ororatech.com
+    shortName = "OroraTech GmbH. employees";
+    scope = "Team for packages maintained by employees of OroraTech GmbH.";
+    # Edits to this list should only be done by an already existing member.
+    members = [ ];
+  };
+
   pantheon = {
     members = [
       davidak
