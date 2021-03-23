From: "seghers" <seghers@captje.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] 'fix: Checking EditorConfig: Wrong line endings or new final newline'
Date: Tue, 23 Mar 2021 22:43:09 +0000
Message-ID: <117412.patch.4d762d2e1b3d@nixpkgs.nixlore.dev>
In-Reply-To: <117412@nixpkgs.nixlore.dev>
References: <117412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117412/commits/4d762d2e1b3df6d0b87aca5186c232ace0c25435
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/incapsula-cracker-py3/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/incapsula-cracker-py3/default.nix b/pkgs/development/python-modules/incapsula-cracker-py3/default.nix
index 011c9e0e79f1..e51803917895 100644
--- a/pkgs/development/python-modules/incapsula-cracker-py3/default.nix
+++ b/pkgs/development/python-modules/incapsula-cracker-py3/default.nix
@@ -23,4 +23,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/ziplokk1/incapsula-cracker-py3";
     license = licenses.unlicense;
   };
-}
\ No newline at end of file
+}
