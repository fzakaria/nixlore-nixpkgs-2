From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.metakernel: add missing input
Date: Wed, 14 Dec 2022 01:08:25 +0000
Message-ID: <205996.patch.bc556c9f4099@nixpkgs.nixlore.dev>
In-Reply-To: <205996@nixpkgs.nixlore.dev>
References: <205996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205996/commits/bc556c9f40994d7140f39d36f1b2a9616b820032
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/metakernel/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/metakernel/default.nix b/pkgs/development/python-modules/metakernel/default.nix
index 128d92129c46..b7cecc3ba3da 100644
--- a/pkgs/development/python-modules/metakernel/default.nix
+++ b/pkgs/development/python-modules/metakernel/default.nix
@@ -4,8 +4,9 @@
 , hatchling
 , ipykernel
 , jedi
-, pexpect
 , jupyter_core
+, pexpect
+, pythonOlder
 }:
 
 buildPythonPackage rec {
