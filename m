From: "Johann Wagner" <johann.wagner@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] camunda-modeler: maintained by wdz
Date: Tue, 12 Sep 2023 15:50:32 +0000
Message-ID: <254778.patch.39a7fa1262f1@nixpkgs.nixlore.dev>
In-Reply-To: <254778@nixpkgs.nixlore.dev>
References: <254778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254778/commits/39a7fa1262f1f18e1141d6ed73db500a30c89c9d
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/camunda-modeler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/camunda-modeler/default.nix b/pkgs/applications/misc/camunda-modeler/default.nix
index aa588dee6cbd..5b52aae8df42 100644
--- a/pkgs/applications/misc/camunda-modeler/default.nix
+++ b/pkgs/applications/misc/camunda-modeler/default.nix
@@ -63,7 +63,7 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/camunda/camunda-modeler";
     description = "An integrated modeling solution for BPMN, DMN and Forms based on bpmn.io";
-    maintainers = with maintainers; [ n0emis ];
+    maintainers = teams.wdz.members;
     license = licenses.mit;
     inherit (electron.meta) platforms;
   };
