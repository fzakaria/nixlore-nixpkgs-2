From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.clize: add missing input
Date: Wed, 19 Oct 2022 15:34:41 +0000
Message-ID: <196775.patch.c44448888c84@nixpkgs.nixlore.dev>
In-Reply-To: <196775@nixpkgs.nixlore.dev>
References: <196775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196775/commits/c44448888c840de947d19f33839c13f8ffc508d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clize/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/clize/default.nix b/pkgs/development/python-modules/clize/default.nix
index c4e87fffe4da..a78b55704aec 100644
--- a/pkgs/development/python-modules/clize/default.nix
+++ b/pkgs/development/python-modules/clize/default.nix
@@ -6,6 +6,7 @@
 , od
 , pygments
 , pytestCheckHook
+, pythonOlder
 , python-dateutil
 , setuptools
 , sigtools
