From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pysmbc: add missing input
Date: Sun, 01 Jan 2023 10:30:44 +0000
Message-ID: <208600.patch.7e7a2856a252@nixpkgs.nixlore.dev>
In-Reply-To: <208600@nixpkgs.nixlore.dev>
References: <208600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208600/commits/7e7a2856a2527b53edb0adedf1e4849568708e2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysmbc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pysmbc/default.nix b/pkgs/development/python-modules/pysmbc/default.nix
index f2c1c8dc285d..eace43f38d1b 100644
--- a/pkgs/development/python-modules/pysmbc/default.nix
+++ b/pkgs/development/python-modules/pysmbc/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , samba
 , pkg-config
+, pythonOlder
 }:
 
 buildPythonPackage rec {
