From: "Roger Qiu" <roger.qiu@matrix.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/python-modules/aioitertools/default.nix
Date: Thu, 20 Aug 2020 02:57:22 +0000
Message-ID: <95828.patch.3f5fe0c8733f@nixpkgs.nixlore.dev>
In-Reply-To: <95828@nixpkgs.nixlore.dev>
References: <95828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95828/commits/3f5fe0c8733fd155cc8d7856750f0913ddaddf93
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/aioitertools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
index 7cb0a91b6645..09b76f6777fc 100644
--- a/pkgs/development/python-modules/aioitertools/default.nix
+++ b/pkgs/development/python-modules/aioitertools/default.nix
@@ -1,6 +1,7 @@
 { buildPythonPackage
 , fetchPypi
 , pythonOlder
+, pythonAtLeast
 , typing-extensions
 , lib
 }:
