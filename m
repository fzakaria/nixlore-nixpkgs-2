From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.invoke: remove whitespaces
Date: Sun, 20 Mar 2022 12:31:38 +0000
Message-ID: <164968.patch.95d00c348aeb@nixpkgs.nixlore.dev>
In-Reply-To: <164968@nixpkgs.nixlore.dev>
References: <164968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164968/commits/95d00c348aeb1b8300fe486f471c454653d3329e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/invoke/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/invoke/default.nix b/pkgs/development/python-modules/invoke/default.nix
index 7a2e66dbe151..45711a3dc20e 100644
--- a/pkgs/development/python-modules/invoke/default.nix
+++ b/pkgs/development/python-modules/invoke/default.nix
@@ -9,9 +9,9 @@ buildPythonPackage rec {
   pname = "invoke";
   version = "1.7.0";
   format = "setuptools";
- 
- disabled = pythonOlder "3.7";
- 
+
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-4zLkneQEY/IBYxX1HfQjE4VXcr6GQ1aGFWvBj0W1zGw=";
