From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/python-modules/minichain/default.nix
Date: Wed, 09 Aug 2023 20:41:08 +0000
Message-ID: <248195.patch.79147f87e49d@nixpkgs.nixlore.dev>
In-Reply-To: <248195@nixpkgs.nixlore.dev>
References: <248195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248195/commits/79147f87e49dbc3418da249876d8c98bd35cd987
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/minichain/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/minichain/default.nix b/pkgs/development/python-modules/minichain/default.nix
index 39113a58ec41..259223caa1bf 100644
--- a/pkgs/development/python-modules/minichain/default.nix
+++ b/pkgs/development/python-modules/minichain/default.nix
@@ -13,6 +13,7 @@
 buildPythonPackage rec {
   pname = "minichain";
   version = "0.3.3";
+  format = "setuptools";
 
   # See https://github.com/srush/MiniChain/issues/23 and https://github.com/NixOS/nixpkgs/issues/248185 as to why we
   # don't fetchFromGitHub.
