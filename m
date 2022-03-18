From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] capnproto: regenerate patch with more clear commit message
Date: Fri, 18 Mar 2022 18:55:58 +0000
Message-ID: <164755.patch.04fc58f31d38@nixpkgs.nixlore.dev>
In-Reply-To: <164755@nixpkgs.nixlore.dev>
References: <164755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164755/commits/04fc58f31d38e2dd5ab556c8b57b08a7dc46ab58
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explain what changed, and ensure no one mistakes this for the original
upsteam commit (while giving due attribution).
---
 .../libraries/capnproto/musl-no-fibers.patch           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/capnproto/musl-no-fibers.patch b/pkgs/development/libraries/capnproto/musl-no-fibers.patch
index cda2917ff8f4..bb7804fb0abb 100644
--- a/pkgs/development/libraries/capnproto/musl-no-fibers.patch
+++ b/pkgs/development/libraries/capnproto/musl-no-fibers.patch
@@ -1,8 +1,16 @@
-From 85b4e6074882d62593ae90d6683e24efccb045f0 Mon Sep 17 00:00:00 2001
+From 3d983eff304c28574c330a52d70a60145c9e157e Mon Sep 17 00:00:00 2001
 From: Jonas Vautherin <jonas.vautherin@gmail.com>
 Date: Fri, 14 Jan 2022 00:14:26 +0100
 Subject: [PATCH] Add support for musl
 
+---
+Based on upstream 77ac9154440bcc216fda1092fd5bb51da62ae09c,
+modified slightly by dtzWill to apply to v0.9.1.
+
+(drop whitespace change to a cmake "if (WITH_OPENSSL)",
+leave the other instance of that change since it applies)
+---
+
 Co-authored-by: Guillaume Papin <guillaume.papin@epitech.eu>
 (cherry picked from commit 77ac9154440bcc216fda1092fd5bb51da62ae09c)
 ---
