From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] Update pkgs/build-support/setup-hooks/auto-patchelf.py
Date: Wed, 08 Dec 2021 22:09:32 +0000
Message-ID: <149731.patch.91f96ef3c98a@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731/commits/91f96ef3c98a11cbf2699e52a02c423e4327a99f
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/setup-hooks/auto-patchelf.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
index ae54b0b35494..8d68dc3fd3e8 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.py
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.py
@@ -313,4 +313,3 @@ if __name__ == "__main__":
         main()
     else:
         sys.exit("Failed to parse dynamic linker (ld) properties.")
-
