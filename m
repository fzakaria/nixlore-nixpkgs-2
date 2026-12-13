From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] famly-fetch: enable version check
Date: Sun, 13 Dec 2026 18:40:44 +0000
Message-ID: <601965.patch.2a75a15a313e@nixpkgs.nixlore.dev>
In-Reply-To: <601965@nixpkgs.nixlore.dev>
References: <601965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601965/commits/2a75a15a313e71498c4f9397972c8d9caf31c8d5
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I7c3e0ea945594bd9bba5d8c461706ede6a6a6964
---
 pkgs/by-name/fa/famly-fetch/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fa/famly-fetch/package.nix b/pkgs/by-name/fa/famly-fetch/package.nix
index afb40e82406b..c538b30275bd 100644
--- a/pkgs/by-name/fa/famly-fetch/package.nix
+++ b/pkgs/by-name/fa/famly-fetch/package.nix
@@ -29,8 +29,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "famly_fetch" ];
 
-  # No tests in the repository
-  doCheck = false;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
