From: "Roger Qiu" <roger.qiu@matrix.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/python-modules/aioitertools/default.nix
Date: Thu, 20 Aug 2020 02:57:20 +0000
Message-ID: <95828.patch.24829b527288@nixpkgs.nixlore.dev>
In-Reply-To: <95828@nixpkgs.nixlore.dev>
References: <95828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95828/commits/24829b527288c8cfdf15a99a67ecfa93b26cc56c
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/aioitertools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
index 46b7d605f9f4..0f61c4732a80 100644
--- a/pkgs/development/python-modules/aioitertools/default.nix
+++ b/pkgs/development/python-modules/aioitertools/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   ];
 
   checkPhase = ''
-    python -m aioitertools.tests
+    ${python.interpreter} -m aioitertools.tests
   '';
 
   meta = with lib; {
