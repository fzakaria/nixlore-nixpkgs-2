From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] Apply suggestions from code review
Date: Wed, 08 Dec 2021 22:09:35 +0000
Message-ID: <149731.patch.002f231bcced@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/002f231bcced902d54a8e7ff779a77a63b4b9c1d
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index 87e88804f2c8..2e17750b9303 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -239,7 +239,6 @@ def autoPatchelf(
 
 
 def main():
-
     parser = argparse.ArgumentParser(
         prog="auto-patchelf",
         description="""auto-patchelf tries as hard as possible to patch the\
