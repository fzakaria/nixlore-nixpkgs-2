From: "^x3ro" <git@x3ro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] oh-my-posh: Disable trailing whitespace check for "expected test output" file
Date: Wed, 19 Jan 2022 13:43:11 +0000
Message-ID: <155639.patch.a9106332de3e@nixpkgs.nixlore.dev>
In-Reply-To: <155639@nixpkgs.nixlore.dev>
References: <155639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155639/commits/a9106332de3e0e42761d43426f48dfb4bf8e6b14
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/oh-my-posh/.editorconfig | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 pkgs/tools/misc/oh-my-posh/.editorconfig

diff --git a/pkgs/tools/misc/oh-my-posh/.editorconfig b/pkgs/tools/misc/oh-my-posh/.editorconfig
new file mode 100644
index 000000000000..f486579b3bb4
--- /dev/null
+++ b/pkgs/tools/misc/oh-my-posh/.editorconfig
@@ -0,0 +1,2 @@
+[test/expected-prompt.agnoster.out]
+    trim_trailing_whitespace = unset
