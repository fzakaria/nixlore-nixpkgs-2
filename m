From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flit-core comment
Date: Wed, 02 Dec 2020 17:18:02 +0000
Message-ID: <105714.patch.a5792efa544f@nixpkgs.nixlore.dev>
In-Reply-To: <105714@nixpkgs.nixlore.dev>
References: <105714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105714/commits/a5792efa544f5229ce1d565e32b07643ee42f20e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flit-core/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/flit-core/default.nix b/pkgs/development/python-modules/flit-core/default.nix
index d0b83d30ea27..3d7f98d6c21c 100644
--- a/pkgs/development/python-modules/flit-core/default.nix
+++ b/pkgs/development/python-modules/flit-core/default.nix
@@ -4,6 +4,9 @@
 , flit
 }:
 
+# This is a package for bootstrapping the Python packages set.
+# What is passed to `src` needs to have already been unpacked.
+
 buildPythonPackage rec {
   pname = "flit-core";
   inherit (flit) version;
