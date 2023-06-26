From: "Miao, ZhiCheng" <zhicheng.miao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python311Packages.py-eth-sig-utils: mark broken
Date: Mon, 26 Jun 2023 21:24:01 +0000
Message-ID: <240007.patch.3b29138b2545@nixpkgs.nixlore.dev>
In-Reply-To: <240007@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007/commits/3b29138b25456a8f868279ac6ce2a1b6c69fef2b
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-eth-sig-utils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/py-eth-sig-utils/default.nix b/pkgs/development/python-modules/py-eth-sig-utils/default.nix
index 3db729884035..162b2d157069 100644
--- a/pkgs/development/python-modules/py-eth-sig-utils/default.nix
+++ b/pkgs/development/python-modules/py-eth-sig-utils/default.nix
@@ -40,5 +40,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/rmeissner/py-eth-sig-utils";
     license = licenses.mit;
     maintainers = with maintainers; [ SuperSandro2000 ];
+    # TODO: upstream is stale and doesn't not work with the new `eth-abi` package any more.
+    broken = true;
   };
 }
