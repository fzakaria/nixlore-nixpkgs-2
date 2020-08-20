From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/47] hackage2nix: update list of broken builds to fix evaluation errors on Hydra
Date: Thu, 20 Aug 2020 16:53:59 +0000
Message-ID: <95866.patch.0843aa75de59@nixpkgs.nixlore.dev>
In-Reply-To: <95866@nixpkgs.nixlore.dev>
References: <95866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95866/commits/0843aa75de59002392a963d834001373b355dccb
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 0c93b0754fdd..a9b0b88eaef8 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -3747,6 +3747,7 @@ broken-packages:
   - cgen
   - cgi-utils
   - cgrep
+  - chainweb-mining-client
   - chalkboard
   - chalkboard-viewer
   - charade
