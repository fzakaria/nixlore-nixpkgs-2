From: "Mukund Lakshman" <yaymukund@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add a comment to update script.
Date: Tue, 31 Aug 2021 11:42:16 +0000
Message-ID: <136288.patch.2d9b8a81e299@nixpkgs.nixlore.dev>
In-Reply-To: <136288@nixpkgs.nixlore.dev>
References: <136288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136288/commits/2d9b8a81e299d581330b81dd0aa571c802d72599
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/update.py | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
index fa80b58eb386..326e30dd5d72 100755
--- a/pkgs/misc/vim-plugins/update.py
+++ b/pkgs/misc/vim-plugins/update.py
@@ -9,6 +9,11 @@
 # linted:
 # $ nix run nixpkgs.python3Packages.flake8 -c flake8 --ignore E501,E265,E402 update.py
 
+# If you see `HTTP Error 429: too many requests` errors while running this script,
+# refer to:
+#
+# https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#updating-plugins-in-nixpkgs-updating-plugins-in-nixpkgs
+
 import inspect
 import os
 import sys
