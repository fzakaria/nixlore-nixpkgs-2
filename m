From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/83] agentsploit: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:30:31 +0000
Message-ID: <601939.patch.8a46a472b169@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/8a46a472b1699b72e02649f051c9c5e39f3d30af
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ice6fa57348f3a88419a497e43db98a296a6a6964
---
 pkgs/by-name/ag/agentsploit/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ag/agentsploit/package.nix b/pkgs/by-name/ag/agentsploit/package.nix
index 0c27f7265a80..25c210ea3b7e 100644
--- a/pkgs/by-name/ag/agentsploit/package.nix
+++ b/pkgs/by-name/ag/agentsploit/package.nix
@@ -54,8 +54,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/integration/"
   ];
 
-  doInstallCheck = true;
-
   versionCheckProgramArg = [ "version" ];
 
   pythonImportsCheck = [ "agentsploit" ];
