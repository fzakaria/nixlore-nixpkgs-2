From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.scooby: add changelog to meta
Date: Thu, 26 Jan 2023 18:57:55 +0000
Message-ID: <212822.patch.1a96861bb3dc@nixpkgs.nixlore.dev>
In-Reply-To: <212822@nixpkgs.nixlore.dev>
References: <212822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212822/commits/1a96861bb3dcc60300cbce93091f7e8fe1c7a371
X-GitHub-Login: wegank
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
