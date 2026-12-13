From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/83] apm-cli: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:32 +0000
Message-ID: <601939.patch.d95b9cb07f96@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/d95b9cb07f962dd97aeaf64e0008de0a582b655a
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I26afc8958765e02798aa8b2ad754ea416a6a6964
---
 pkgs/by-name/ap/apm-cli/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ap/apm-cli/package.nix b/pkgs/by-name/ap/apm-cli/package.nix
index dc905d30a1af..930bb8cc38bc 100644
--- a/pkgs/by-name/ap/apm-cli/package.nix
+++ b/pkgs/by-name/ap/apm-cli/package.nix
@@ -77,8 +77,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     versionCheckHook
   ];
 
-  doInstallCheck = true;
-
   meta = {
     description = "Agent Package Manager";
     homepage = "https://github.com/microsoft/apm";
