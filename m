From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.mkdocs: fix indent
Date: Sun, 23 Jan 2022 17:39:13 +0000
Message-ID: <156347.patch.10d33eee2de8@nixpkgs.nixlore.dev>
In-Reply-To: <156347@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347/commits/10d33eee2de8404805cef918511f40f1541d49d7
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
index a9c9591abfac..c73ed266f51d 100644
--- a/pkgs/development/python-modules/mkdocs/default.nix
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -16,7 +16,7 @@
 , pyyaml
 , pyyaml-env-tag
 , watchdog
-# testing deps
+  # testing deps
 , Babel
 , mock
 , pytestCheckHook
