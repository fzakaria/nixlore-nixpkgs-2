From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electrum: fix build by requiring dnspython1 instead of dnspython
Date: Sat, 29 Aug 2020 11:12:46 +0000
Message-ID: <96596.patch.879f2e90e2bc@nixpkgs.nixlore.dev>
In-Reply-To: <96596@nixpkgs.nixlore.dev>
References: <96596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96596/commits/879f2e90e2bc7ce05cf34f614dfb3aabf6c68455
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 4d078f392242..f41282db7a42 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -67,7 +67,7 @@ python3Packages.buildPythonApplication {
     aiorpcx
     attrs
     bitstring
-    dnspython
+    dnspython1
     ecdsa
     jsonrpclib-pelix
     matplotlib
