From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] Update auto-patchelf.py
Date: Wed, 08 Dec 2021 22:09:50 +0000
Message-ID: <149731.patch.0b326f2bbb85@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/0b326f2bbb850b6d498adfbc5db71aec187688df
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PEP8: ignoreMissing -> ignore_missing
---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index cef977ad7eab..056bbb97ab9c 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -282,7 +282,6 @@ def main():
                     'libraries in the provided paths.')
     parser.add_argument(
         "--ignore-missing",
-        dest="ignoreMissing",
         action="store_true",
         help="Do not fail when some dependencies are not found.")
     parser.add_argument(
@@ -309,7 +308,7 @@ def main():
         args.libs,
         args.runtime_dependencies,
         args.recursive,
-        args.ignoreMissing)
+        args.ignore_missing)
 
 
 interpreter_path = None
