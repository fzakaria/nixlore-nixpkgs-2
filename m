From: "Aroun Olorin" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] description
Date: Sat, 01 Apr 2023 05:00:40 +0000
Message-ID: <224169.patch.51ae907ca8b0@nixpkgs.nixlore.dev>
In-Reply-To: <224169@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169/commits/51ae907ca8b0a1b37d052b2b807e38bb62b6b1aa
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/anylogic/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
index 6a1e8d349d49..ff6f23e2eab5 100644
--- a/pkgs/applications/science/logic/anylogic/default.nix
+++ b/pkgs/applications/science/logic/anylogic/default.nix
@@ -58,7 +58,8 @@ in
 
     meta = with lib; {
       homepage = "https://www.anylogic.com/";
-      description = "AnyLogic is a cross-platform multimethod simulation modeling tool developed by The AnyLogic Company (former XJ Technologies). It supports agent-based, discrete event, and system dynamics simulation methodologies";
+      description = "AnyLogic Personal Learning Edition - for beginners and students";
+      longDescription = "AnyLogic is a cross-platform multimethod simulation modeling tool developed by The AnyLogic Company (former XJ Technologies). It supports agent-based, discrete event, and system dynamics simulation methodologies";
       sourceProvenance = with sourceTypes; [ binaryBytecode ];
       license = licenses.unfreeRedistributable;
       platforms = ["x86_64-linux" "x86_64-darwin"];
