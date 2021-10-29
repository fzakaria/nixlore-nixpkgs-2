From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] vscode-lldb: pin vsce version to fix build
Date: Fri, 29 Oct 2021 15:32:05 +0000
Message-ID: <143683.patch.1d1dd5ddfd30@nixpkgs.nixlore.dev>
In-Reply-To: <143683@nixpkgs.nixlore.dev>
References: <143683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143683/commits/1d1dd5ddfd30049acb94a71689a5861addcf4e00
X-GitHub-Login: osintowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json b/pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json
index 1998d1e46a36..2e5670d3039d 100644
--- a/pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json
+++ b/pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json
@@ -15,7 +15,7 @@
     "memory-streams": "^0.1.3",
     "vscode-debugprotocol": "^1.47.0",
     "vscode-debugadapter-testsupport": "^1.47.0",
-    "vsce": "^1.88.0",
+    "vsce": "=1.88.0",
     "webpack": "^5.37.1",
     "webpack-cli": "^4.7.0",
     "ts-loader": "^8.0.0"
