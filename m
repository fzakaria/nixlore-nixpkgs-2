From: "michaelCTS" <132582212+michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] refactor: fix typo
Date: Fri, 21 Jul 2023 10:25:00 +0000
Message-ID: <244648.patch.2073899b92c1@nixpkgs.nixlore.dev>
In-Reply-To: <244648@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648/commits/2073899b92c1085f383f8141cb33976ec3e0c734
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: toonn <toonn@toonn.io>
---
 pkgs/build-support/setup-hooks/patch-dylib.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/patch-dylib.sh b/pkgs/build-support/setup-hooks/patch-dylib.sh
index 41b2bc9ad7da..62f4e86efdca 100644
--- a/pkgs/build-support/setup-hooks/patch-dylib.sh
+++ b/pkgs/build-support/setup-hooks/patch-dylib.sh
@@ -5,7 +5,7 @@
 # where library dependencies can be found.
 #
 # For example if a.dylib depended on /usr/lib/b.dylib, there's a chance the latter
-# does not actually exist and can be found somewhere in /nix/store/XXX-libb/lib/b.dylib.
+# does not actually exist and can be found somewhere in /nix/store/XXX-lib/lib/b.dylib.
 #
 # Dependencies:
 #  - ripgrep
