From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.geniushub-client: add changelog to meta
Date: Tue, 03 Jan 2023 21:46:24 +0000
Message-ID: <208937.patch.9e7c33222fb1@nixpkgs.nixlore.dev>
In-Reply-To: <208937@nixpkgs.nixlore.dev>
References: <208937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208937/commits/9e7c33222fb1aebbd47d53f152faa05cdb32093b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geniushub-client/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/geniushub-client/default.nix b/pkgs/development/python-modules/geniushub-client/default.nix
index 019c1e1a21bc..b0fbf657abb0 100644
--- a/pkgs/development/python-modules/geniushub-client/default.nix
+++ b/pkgs/development/python-modules/geniushub-client/default.nix
@@ -20,11 +20,14 @@ buildPythonPackage rec {
   # tests only implemented after 0.6.30
   doCheck = false;
 
-  pythonImportsCheck = [ "geniushubclient" ];
+  pythonImportsCheck = [
+    "geniushubclient"
+  ];
 
   meta = with lib; {
     description = "Aiohttp-based client for Genius Hub systems";
     homepage = "https://github.com/zxdavb/geniushub-client";
+    changelog = "https://github.com/manzanotti/geniushub-client/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
   };
