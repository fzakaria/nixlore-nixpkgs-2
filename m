From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] haskellPackages.hercules-ci-agent: Configure unbroken
Date: Fri, 20 Nov 2020 21:52:09 +0000
Message-ID: <104424.patch.f1f853958305@nixpkgs.nixlore.dev>
In-Reply-To: <104424@nixpkgs.nixlore.dev>
References: <104424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104424/commits/f1f8539583051c5bb90121344041d978c9bf98da
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix.yaml          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index a2df3f84670a..da45b4124bfa 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2712,6 +2712,9 @@ package-maintainers:
     - Agda
   roberth:
     - arion-compose
+    - hercules-ci-agent
+    - hercules-ci-api-agent
+    - hercules-ci-api-core
   cdepillabout:
     - pretty-simple
     - spago
@@ -6208,9 +6211,6 @@ broken-packages:
   - HERA
   - herbalizer
   - HerbiePlugin
-  - hercules-ci-agent
-  - hercules-ci-api-agent
-  - hercules-ci-api-core
   - heredocs
   - Hermes
   - hermit
