From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.zeroc-ice: add import check
Date: Mon, 23 Aug 2021 08:08:48 +0000
Message-ID: <135405.patch.20ba79d5d178@nixpkgs.nixlore.dev>
In-Reply-To: <135405@nixpkgs.nixlore.dev>
References: <135405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135405/commits/20ba79d5d17865f7a535497bc4a71d4a755486ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zeroc-ice/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/zeroc-ice/default.nix b/pkgs/development/python-modules/zeroc-ice/default.nix
index 7e02a175643a..92d9a4a84873 100644
--- a/pkgs/development/python-modules/zeroc-ice/default.nix
+++ b/pkgs/development/python-modules/zeroc-ice/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage rec {
 
   buildInputs = [ openssl bzip2 ];
 
+  pythonImportsCheck = [ "Ice" ];
+
   meta = with lib; {
     homepage = "https://zeroc.com/";
     license = licenses.gpl2;
