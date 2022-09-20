From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] remove `hydra` swimlane
Date: Tue, 20 Sep 2022 10:25:57 +0000
Message-ID: <192058.patch.b3faf764dff7@nixpkgs.nixlore.dev>
In-Reply-To: <192058@nixpkgs.nixlore.dev>
References: <192058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192058/commits/b3faf764dff7b585f88b9e65adb77d35db08d0fb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/diagrams/pull-request.plantuml | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/doc/diagrams/pull-request.plantuml b/doc/diagrams/pull-request.plantuml
index 95d1bc6e4f49..d84a4a3452dd 100644
--- a/doc/diagrams/pull-request.plantuml
+++ b/doc/diagrams/pull-request.plantuml
@@ -6,7 +6,6 @@ endheader
 
 title NixOS - Pull request workflow
 
-|#d1ecf1|Hydra|
 |#4078c0|Github|
 |#grey|Maintainer|
 |#white|Contributor|
@@ -57,15 +56,6 @@ start
   |Maintainer|
   :<&heart> Thank the contributor;
   end fork
-
-  |Hydra|
-  :<&bolt> Start new jobset build>
-  if (Evaluation is green?) is (no) then
-
-  stop
-  else (yes)
-  endif
-
-  :<&cog> Update channel and git branch>
+  |Contributor|
 end
 @enduml
