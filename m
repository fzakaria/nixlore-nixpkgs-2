From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/43] hackage2nix: update the list of broken packages
Date: Fri, 13 Nov 2020 21:09:26 +0000
Message-ID: <103740.patch.e4955d965764@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740/commits/e4955d965764090bf419a30b2e84444ea077f533
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kiwi, please check the state of glirc. matterhorn, mattermost-api, and mattermost-api-qc.

@roberth, please check hercules-ci-agent, hercules-ci-api-core, and hercules-ci-api-agent.
---
 .../haskell-modules/configuration-hackage2nix.yaml | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index e39afc0394df..ca1e6b198b8b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2668,10 +2668,6 @@ package-maintainers:
     - streaming-wai
   kiwi:
     - Unique
-    - glirc
-    - matterhorn
-    - mattermost-api
-    - mattermost-api-qc
   psibi:
     - path-pieces
     - persistent
@@ -2682,9 +2678,6 @@ package-maintainers:
     - Agda
   roberth:
     - arion-compose
-    - hercules-ci-agent
-    - hercules-ci-api-core
-    - hercules-ci-api-agent
   cdepillabout:
     - pretty-simple
     - spago
@@ -5514,6 +5507,7 @@ broken-packages:
   - gli
   - glicko
   - glider-nlp
+  - glirc
   - GLMatrix
   - glob-posix
   - global
@@ -6188,6 +6182,9 @@ broken-packages:
   - HERA
   - herbalizer
   - HerbiePlugin
+  - hercules-ci-agent
+  - hercules-ci-api-agent
+  - hercules-ci-api-core
   - heredocs
   - Hermes
   - hermit
@@ -7719,6 +7716,9 @@ broken-packages:
   - matrix-market
   - matrix-sized
   - matsuri
+  - matterhorn
+  - mattermost-api
+  - mattermost-api-qc
   - maude
   - maxent
   - maxent-learner-hw
