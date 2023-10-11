From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list.nix: add ocaml
Date: Wed, 11 Oct 2023 15:51:37 +0000
Message-ID: <260469.patch.a3a74c2e8e4f@nixpkgs.nixlore.dev>
In-Reply-To: <260469@nixpkgs.nixlore.dev>
References: <260469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260469/commits/a3a74c2e8e4f515027eb6ae45eba087f9eb89a38
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6b90ce30588b..b8811da00299 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -682,6 +682,18 @@ with lib.maintainers; {
     shortName = "Numtide team";
   };
 
+  ocaml = {
+    members = [
+      alizter
+    ];
+    githubTeams = [
+      "ocaml"
+    ];
+    scope = "Maintain the OCaml compiler and package set.";
+    shortName = "OCaml";
+    enableFeatureFreezePing = true;
+  };
+
   openstack = {
     members = [
       SuperSandro2000
