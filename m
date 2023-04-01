From: "Aroun" <login@b-vo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] more space
Date: Sat, 01 Apr 2023 05:00:36 +0000
Message-ID: <224169.patch.56268a6e5e50@nixpkgs.nixlore.dev>
In-Reply-To: <224169@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169/commits/56268a6e5e5023de8b2536bc0fbc3a24cd47d388
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/logic/anylogic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
index 55261eb4557c..5bc579f90cd2 100644
--- a/pkgs/applications/science/logic/anylogic/default.nix
+++ b/pkgs/applications/science/logic/anylogic/default.nix
@@ -59,9 +59,9 @@ in
     meta = with lib; {
       homepage = "https://www.anylogic.com/";
       description = "AnyLogic is a cross-platform multimethod simulation modeling tool developed by The AnyLogic Company (former XJ Technologies). It supports agent-based, discrete event, and system dynamics simulation methodologies";
-      sourceProvenance = with sourceTypes; [binaryBytecode];
+      sourceProvenance = with sourceTypes; [ binaryBytecode ];
       license = licenses.unfreeRedistributable;
       platforms = ["x86_64-linux" "x86_64-darwin"];
-      maintainers = with maintainers; [zahrun];
+      maintainers = with maintainers; [ zahrun ];
     };
   }
