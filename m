From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/83] python3Packages.cnvkit: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:18 +0000
Message-ID: <601939.patch.49e7db7c2800@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/49e7db7c28001f551f642187e80b606a1d85be6e
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I3e5c8f87048e24ad2d75b54555dc8efc6a6a6964
---
 pkgs/development/python-modules/cnvkit/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/cnvkit/default.nix b/pkgs/development/python-modules/cnvkit/default.nix
index 8a2dffbc9fb4..28745e19b3b0 100644
--- a/pkgs/development/python-modules/cnvkit/default.nix
+++ b/pkgs/development/python-modules/cnvkit/default.nix
@@ -121,8 +121,6 @@ buildPythonPackage (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  doInstallCheck = true;
-
   pythonImportsCheck = [ "cnvlib" ];
 
   nativeCheckInputs = [
