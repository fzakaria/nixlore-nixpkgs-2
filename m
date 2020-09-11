From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] hackage2nix: update list of broken builds to fix evaluation errors
Date: Fri, 11 Sep 2020 15:44:12 +0000
Message-ID: <97784.patch.22e7919daed3@nixpkgs.nixlore.dev>
In-Reply-To: <97784@nixpkgs.nixlore.dev>
References: <97784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97784/commits/22e7919daed3c7b54f2d2c0378fcf391bfe1c3fe
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 721874e20ca8..bcbf09a4070d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -3971,6 +3971,7 @@ broken-packages:
   - compdata-automata
   - compdata-dags
   - compdata-param
+  - compdoc
   - competition
   - compilation
   - complexity
@@ -3978,6 +3979,7 @@ broken-packages:
   - composite-aeson
   - composite-aeson-path
   - composite-aeson-refined
+  - composite-aeson-throw
   - composite-binary
   - composite-ekg
   - composite-opaleye
