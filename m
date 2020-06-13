From: "Valentin Lorentz" <progval+github@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/misc/vim-plugins/update.py
Date: Sat, 13 Jun 2020 20:40:12 +0000
Message-ID: <90257.patch.61597f8734cc@nixpkgs.nixlore.dev>
In-Reply-To: <90257@nixpkgs.nixlore.dev>
References: <90257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90257/commits/61597f8734cc35e78e633dfa5e8f31324903d5c7
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Timo Kaufmann <timokau@zoho.com>
---
 pkgs/misc/vim-plugins/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
index 10bd315b2fd7..64b36e014467 100755
--- a/pkgs/misc/vim-plugins/update.py
+++ b/pkgs/misc/vim-plugins/update.py
@@ -431,7 +431,7 @@ let
             else:
                 submodule_attr = ""
 
-            if plugin.description:
+            if plugin.description is not None:
                 escaped_description = plugin.description.replace(
                     '"', r"\""
                 )  # good enough
