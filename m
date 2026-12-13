From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/83] nomm: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:59 +0000
Message-ID: <601939.patch.04b62a1cb804@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/04b62a1cb8046f10e37627f0a8d9fa8dea9158cd
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I7a622b2d51c231af2b82d8395d87c53e6a6a6964
---
 pkgs/by-name/no/nomm/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/no/nomm/package.nix b/pkgs/by-name/no/nomm/package.nix
index 62a8f2e36bbc..854bbb1b4e44 100644
--- a/pkgs/by-name/no/nomm/package.nix
+++ b/pkgs/by-name/no/nomm/package.nix
@@ -103,7 +103,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     }"
   '';
 
-  doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
     $out/bin/nomm --help
