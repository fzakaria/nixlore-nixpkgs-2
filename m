From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hydra-unstable: wip: add some required test dependencies
Date: Wed, 27 Oct 2021 19:44:04 +0000
Message-ID: <143216.patch.6fb462ccb48c@nixpkgs.nixlore.dev>
In-Reply-To: <143216@nixpkgs.nixlore.dev>
References: <143216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143216/commits/6fb462ccb48ce61df3da2a6f9080686297fdb07d
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will enable doCheck when it fully works.
---
 pkgs/development/tools/misc/hydra/common.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
index 6c3478ce0761..7a262b356737 100644
--- a/pkgs/development/tools/misc/hydra/common.nix
+++ b/pkgs/development/tools/misc/hydra/common.nix
@@ -109,6 +109,8 @@ else
         StringCompareConstantTime
         SysHostnameLong
         TermSizeAny
+        Test2Harness
+        TestPostgreSQL
         TextDiff
         TextTable
         XMLSimple
@@ -135,7 +137,8 @@ else
       sqlite
       libpqxx_6
       top-git
-      mercurial /*darcs*/
+      mercurial
+      darcs
       subversion
       breezy
       openssl
