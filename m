From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python310Packages.py-sr25519-bindings: mark broken
Date: Wed, 14 Dec 2022 23:09:31 +0000
Message-ID: <206150.patch.b0398b8882a2@nixpkgs.nixlore.dev>
In-Reply-To: <206150@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150/commits/b0398b8882a2ce4c710794f3e39cfab7d5b500a5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-sr25519-bindings/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
index 650e259f982b..3d588302db63 100644
--- a/pkgs/development/python-modules/py-sr25519-bindings/default.nix
+++ b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
@@ -56,5 +56,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/polkascan/py-sr25519-bindings";
     license = licenses.asl20;
     maintainers = with maintainers; [ onny stargate01 ];
+    # cargo.lock needs to be updated
+    broken = true;
   };
 }
