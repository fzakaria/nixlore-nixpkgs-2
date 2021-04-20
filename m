From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.vadimcn.vscode-lldb: 1.6.3 -> 1.6.4
Date: Tue, 20 Apr 2021 12:07:52 +0000
Message-ID: <119945.patch.1dc8d8f0c443@nixpkgs.nixlore.dev>
In-Reply-To: <119945@nixpkgs.nixlore.dev>
References: <119945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119945/commits/1dc8d8f0c443df7c477dd44c3c914085d8c40347
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vsce` need to be locked to 1.88.0, or build will fail.
Since currently liblldb.so and lldb-server are in different outputs of lldb
need to set `LLDB_DEBUGSERVER_PATH` to let liblldb.so find the server.
---
 .../node-packages/node-packages.nix           | 7804 ++++++++---------
 .../vscode-lldb/build-deps/package.json       |   19 +-
 .../vscode-extensions/vscode-lldb/default.nix |   11 +-
 3 files changed, 3532 insertions(+), 4302 deletions(-)

[nixlore: this patch is 658886 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json b/pkgs/misc/vscode-extensions/vscode-lldb/build-deps/package.json
diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1dc8d8f0c443df7c477dd44c3c914085d8c40347.patch
