From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitignore: Add symlinks produced by `:bl` in repl
Date: Thu, 03 Aug 2023 23:29:26 +0000
Message-ID: <247046.patch.d44cf611fb7e@nixpkgs.nixlore.dev>
In-Reply-To: <247046@nixpkgs.nixlore.dev>
References: <247046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247046/commits/d44cf611fb7e67eab2c07edf738e0da0e3834c61
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitignore b/.gitignore
index b1018d44b833..b23460ec9198 100644
--- a/.gitignore
+++ b/.gitignore
@@ -9,6 +9,7 @@
 outputs/
 result-*
 result
+repl-result-*
 !pkgs/development/python-modules/result
 /doc/NEWS.html
 /doc/NEWS.txt
