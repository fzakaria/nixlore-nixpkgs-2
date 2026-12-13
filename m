From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/83] inkscape-extensions.silhouette: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:30 +0000
Message-ID: <601939.patch.9f442b4231ee@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/9f442b4231eed0bfab22c40d8b8646c4561cb462
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I2f17967130c4f13923e419cfae54bdb46a6a6964
---
 .../graphics/inkscape/extensions/silhouette/default.nix          | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
index ed296d119eda..c2e3fe873cd8 100644
--- a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
@@ -63,7 +63,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   doCheck = true;
-  doInstallCheck = true;
 
   installPhase = ''
     runHook preInstall
