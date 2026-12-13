From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.exrex: 0.12.0 -> 0.14.0
Date: Sun, 13 Dec 2026 19:22:28 +0000
Message-ID: <601979.patch.3782a9748b94@nixpkgs.nixlore.dev>
In-Reply-To: <601979@nixpkgs.nixlore.dev>
References: <601979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601979/commits/3782a9748b9439ce0b0e74fbe4229e8e77999351
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exrex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/exrex/default.nix b/pkgs/development/python-modules/exrex/default.nix
index db55b700bb13..298661452a76 100644
--- a/pkgs/development/python-modules/exrex/default.nix
+++ b/pkgs/development/python-modules/exrex/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "exrex";
-  version = "0.12.0";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
