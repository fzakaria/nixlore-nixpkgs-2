From: "Filipe Regadas" <oss@regadas.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert: scala-cli: add aarch64-darwin to sources #178711
Date: Fri, 29 Jul 2022 07:26:35 +0000
Message-ID: <183601.patch.ad9b9f5ce3e3@nixpkgs.nixlore.dev>
In-Reply-To: <183601@nixpkgs.nixlore.dev>
References: <183601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183601/commits/ad9b9f5ce3e3a3eceab403f22e18c748698ea77f
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scala-cli only has x86 binary and should be used via an overlay. This is in line with all the other darwin packages.
---
 pkgs/development/tools/build-managers/scala-cli/sources.json | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/scala-cli/sources.json b/pkgs/development/tools/build-managers/scala-cli/sources.json
index 849c6b29b4b2..7f4c2b121656 100644
--- a/pkgs/development/tools/build-managers/scala-cli/sources.json
+++ b/pkgs/development/tools/build-managers/scala-cli/sources.json
@@ -1,10 +1,6 @@
 {
   "version": "0.1.10",
   "assets": {
-    "aarch64-darwin": {
-      "asset": "scala-cli-x86_64-apple-darwin.gz",
-      "sha256": "1dqvvdwmakdbbq02h33impv84jzks6ba33jgaf2py4rri6hr84rg"
-    },
     "x86_64-darwin": {
       "asset": "scala-cli-x86_64-apple-darwin.gz",
       "sha256": "1dqvvdwmakdbbq02h33impv84jzks6ba33jgaf2py4rri6hr84rg"
