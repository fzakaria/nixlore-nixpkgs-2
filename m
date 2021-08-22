From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.pyviz-comms: add import check
Date: Sun, 22 Aug 2021 09:06:55 +0000
Message-ID: <135233.patch.d4fff5ecec41@nixpkgs.nixlore.dev>
In-Reply-To: <135233@nixpkgs.nixlore.dev>
References: <135233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135233/commits/d4fff5ecec41fa26eef49bccc36e4e487fb51bc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyviz-comms/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyviz-comms/default.nix b/pkgs/development/python-modules/pyviz-comms/default.nix
index 3b96fbc50ec3..71b9b064aaab 100644
--- a/pkgs/development/python-modules/pyviz-comms/default.nix
+++ b/pkgs/development/python-modules/pyviz-comms/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage rec {
   # there are not tests with the package
   doCheck = false;
 
+  pythonImportsCheck = [ "pyviz_comms" ];
+
   passthru.tests = {
     inherit panel;
   };
