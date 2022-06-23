From: "regadas" <oss@regadas.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add scala-cli aarch64-darwin
Date: Thu, 23 Jun 2022 11:32:14 +0000
Message-ID: <178711.patch.83543ec972ec@nixpkgs.nixlore.dev>
In-Reply-To: <178711@nixpkgs.nixlore.dev>
References: <178711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178711/commits/83543ec972ecce8a9820660c74f002447167f57d
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporarly ref x86 binaries
---
 pkgs/development/tools/build-managers/scala-cli/sources.json | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/build-managers/scala-cli/sources.json b/pkgs/development/tools/build-managers/scala-cli/sources.json
index 5bf6e5f3e2fd..bd3a4efc57bf 100644
--- a/pkgs/development/tools/build-managers/scala-cli/sources.json
+++ b/pkgs/development/tools/build-managers/scala-cli/sources.json
@@ -1,6 +1,10 @@
 {
   "version": "0.1.8",
   "assets": {
+    "aarch64-darwin": {
+      "asset": "scala-cli-x86_64-apple-darwin.gz",
+      "sha256": "1dxhwhdk7kflzn4ckqxfxkz4v26l39ki6ykpml6k6kvy3nn0wwz3"
+    },
     "x86_64-darwin": {
       "asset": "scala-cli-x86_64-apple-darwin.gz",
       "sha256": "1dxhwhdk7kflzn4ckqxfxkz4v26l39ki6ykpml6k6kvy3nn0wwz3"
