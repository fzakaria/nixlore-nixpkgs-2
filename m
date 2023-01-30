From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python310Packages.scooby: add changelog to meta
Date: Mon, 30 Jan 2023 10:54:17 +0000
Message-ID: <213552.patch.1d9b2c55e407@nixpkgs.nixlore.dev>
In-Reply-To: <213552@nixpkgs.nixlore.dev>
References: <213552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213552/commits/1d9b2c55e40708784468d936f4199da24d80c947
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scooby/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/scooby/default.nix b/pkgs/development/python-modules/scooby/default.nix
index 255342186229..968ba1dde1e9 100644
--- a/pkgs/development/python-modules/scooby/default.nix
+++ b/pkgs/development/python-modules/scooby/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/banesullivan/scooby";
     description = "A lightweight tool for reporting Python package versions and hardware resources";
+    changelog = "https://github.com/banesullivan/scooby/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ wegank ];
   };
