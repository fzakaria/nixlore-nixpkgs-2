From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/83] ninjavis: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:58 +0000
Message-ID: <601939.patch.cbef9f866de6@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/cbef9f866de6f16efbd1e5561f659d39d58f0fef
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ia3ec6cc786e3e343e9a80344b5a48a866a6a6964
---
 pkgs/by-name/ni/ninjavis/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/ninjavis/package.nix b/pkgs/by-name/ni/ninjavis/package.nix
index ef9fffcaa235..87f9d8accf5b 100644
--- a/pkgs/by-name/ni/ninjavis/package.nix
+++ b/pkgs/by-name/ni/ninjavis/package.nix
@@ -24,7 +24,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "ninjavis"
   ];
 
-  doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
 
