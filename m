From: "seghers" <seghers@captje.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] 'add pythonImportsCheck'
Date: Tue, 23 Mar 2021 22:43:10 +0000
Message-ID: <117412.patch.f5438fc84e22@nixpkgs.nixlore.dev>
In-Reply-To: <117412@nixpkgs.nixlore.dev>
References: <117412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117412/commits/f5438fc84e2252e91912362b51c9b588413ce5f3
X-GitHub-Login: seghers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/incapsula-cracker-py3/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/incapsula-cracker-py3/default.nix b/pkgs/development/python-modules/incapsula-cracker-py3/default.nix
index e51803917895..c88de2cd1d95 100644
--- a/pkgs/development/python-modules/incapsula-cracker-py3/default.nix
+++ b/pkgs/development/python-modules/incapsula-cracker-py3/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage rec {
 
   doCheck = false;
 
+  pythonImportsCheck = [ "incapsula" ];
+
   meta = with lib; {
     description = "Bypass sites guarded with Incapsula";
     homepage = "https://github.com/ziplokk1/incapsula-cracker-py3";
