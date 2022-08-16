From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pywinrm: remove optional insecure dependency (kerberos)
Date: Tue, 16 Aug 2022 10:45:49 +0000
Message-ID: <186932.patch.02eff92c3ad8@nixpkgs.nixlore.dev>
In-Reply-To: <186932@nixpkgs.nixlore.dev>
References: <186932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186932/commits/02eff92c3ad8324505d6dee69a590e01d3be13d4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6bc5810d7c9ed6feba26139be3610398f71f5d56)
---
 pkgs/development/python-modules/pywinrm/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywinrm/default.nix b/pkgs/development/python-modules/pywinrm/default.nix
index 8830ee67e2d8..0867cfe36f89 100644
--- a/pkgs/development/python-modules/pywinrm/default.nix
+++ b/pkgs/development/python-modules/pywinrm/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-, kerberos
 , mock
 , pytestCheckHook
 , requests
@@ -27,7 +26,6 @@ buildPythonPackage rec {
     requests
     requests_ntlm
     six
-    kerberos
     xmltodict
   ];
 
