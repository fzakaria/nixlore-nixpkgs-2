From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.nuitka: add changelog to meta
Date: Sun, 09 Jul 2023 07:41:53 +0000
Message-ID: <242426.patch.78db9d8edf20@nixpkgs.nixlore.dev>
In-Reply-To: <242426@nixpkgs.nixlore.dev>
References: <242426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242426/commits/78db9d8edf204aa18ae893733e5311a5d9d60604
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nuitka/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index 58e957d54939..11c456b205d9 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage rec {
     description = "Python compiler with full language support and CPython compatibility";
     license = licenses.asl20;
     homepage = "https://nuitka.net/";
+    changelog = "https://github.com/Nuitka/Nuitka/blob/${src.rev}/Changelog.rst";
   };
 
 }
