From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.sphinxcontrib-spelling: update inputs
Date: Sun, 01 May 2022 12:25:02 +0000
Message-ID: <171125.patch.40cb22236675@nixpkgs.nixlore.dev>
In-Reply-To: <171125@nixpkgs.nixlore.dev>
References: <171125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171125/commits/40cb2223667542f4f8961ef8517b18de9370beca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-spelling/default.nix            | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
index 4e91f1944bdc..0a0c0ec6ddeb 100644
--- a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
@@ -6,7 +6,6 @@
 , sphinx
 , pyenchant
 , pbr
-, pythonOlder
 }:
 
 buildPythonPackage rec {
