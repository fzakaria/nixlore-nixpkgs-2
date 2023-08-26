From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.web3: remove myself from maintainers
Date: Sat, 26 Aug 2023 11:20:07 +0000
Message-ID: <251580.patch.b07febf83e2c@nixpkgs.nixlore.dev>
In-Reply-To: <251580@nixpkgs.nixlore.dev>
References: <251580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251580/commits/b07febf83e2c102dc7aa9bab02a3e7847854e3ed
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not have further interest neither time to work on this
in the future.
---
 pkgs/development/python-modules/web3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
index f4afe06461583..af2dedceed6b7 100644
--- a/pkgs/development/python-modules/web3/default.nix
+++ b/pkgs/development/python-modules/web3/default.nix
@@ -67,6 +67,6 @@ buildPythonPackage rec {
     description = "Web3 library for interactions";
     homepage = "https://github.com/ethereum/web3";
     license = licenses.mit;
-    maintainers = with maintainers; [ raitobezarius ];
+    maintainers = with maintainers; [ ];
   };
 }
