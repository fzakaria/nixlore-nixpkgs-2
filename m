From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pudb: remove duplicate input
Date: Sun, 13 Mar 2022 03:17:15 +0000
Message-ID: <163950.patch.bc72629eee81@nixpkgs.nixlore.dev>
In-Reply-To: <163950@nixpkgs.nixlore.dev>
References: <163950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163950/commits/bc72629eee81ce75520f835dbb09257ad3be65b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pudb/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pudb/default.nix b/pkgs/development/python-modules/pudb/default.nix
index 45ab2e840a23..406d81e15bb0 100644
--- a/pkgs/development/python-modules/pudb/default.nix
+++ b/pkgs/development/python-modules/pudb/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , dataclasses
-, pythonOlder
 , fetchPypi
 , jedi
 , pygments
