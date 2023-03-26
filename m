From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] create OCaml team and add to team-list
Date: Sun, 26 Mar 2023 23:13:01 +0000
Message-ID: <223314.patch.44829d3397ad@nixpkgs.nixlore.dev>
In-Reply-To: <223314@nixpkgs.nixlore.dev>
References: <223314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223314/commits/44829d3397ad42aaa3829888d3db0826f6ee22db
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 2201fc7f76bc..3450e141e4ca 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -568,6 +568,14 @@ with lib.maintainers; {
     shortName = "Numtide team";
   };
 
+  ocaml = {
+    members = [
+      alizter
+    ];
+    scope = "Maintain the OCaml ecosystem.";
+    shortName = "OCaml";
+  };
+
   openstack = {
     members = [
       emilytrau
