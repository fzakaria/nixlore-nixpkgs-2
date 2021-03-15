From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] julia: remove unused hashlib import in update-1.5.py
Date: Mon, 15 Mar 2021 20:19:09 +0000
Message-ID: <116466.patch.cc21bf78371c@nixpkgs.nixlore.dev>
In-Reply-To: <116466@nixpkgs.nixlore.dev>
References: <116466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116466/commits/cc21bf78371c6d992c54ec142558d564cbc517ce
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/update-1.5.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/update-1.5.py b/pkgs/development/compilers/julia/update-1.5.py
index 0c883e619d54..e37f37d456bf 100755
--- a/pkgs/development/compilers/julia/update-1.5.py
+++ b/pkgs/development/compilers/julia/update-1.5.py
@@ -1,7 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i python3 -p python3 python3Packages.requests
 
-import hashlib
 import os
 import re
 import requests
