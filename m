From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.uptime-kuma-api: add changelog to meta
Date: Wed, 10 May 2023 18:41:16 +0000
Message-ID: <231145.patch.2467a8efeb31@nixpkgs.nixlore.dev>
In-Reply-To: <231145@nixpkgs.nixlore.dev>
References: <231145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231145/commits/2467a8efeb31aafd00ee2b49a117106558fea19a
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 pkgs/development/python-modules/uptime-kuma-api/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/uptime-kuma-api/default.nix b/pkgs/development/python-modules/uptime-kuma-api/default.nix
index 0c09255e43a3..48bbbf84aa11 100644
--- a/pkgs/development/python-modules/uptime-kuma-api/default.nix
+++ b/pkgs/development/python-modules/uptime-kuma-api/default.nix
@@ -8,6 +8,7 @@
 buildPythonPackage rec {
   pname = "uptime-kuma-api";
   version = "0.13.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
@@ -32,6 +33,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "A Python wrapper for the Uptime Kuma Socket.IO API";
     homepage = "https://github.com/lucasheld/uptime-kuma-api";
+    changelog = "https://github.com/lucasheld/uptime-kuma-api/blob/${version}/CHANGELOG.md";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ julienmalka ];
   };
