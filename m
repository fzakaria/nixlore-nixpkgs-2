From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] copy-modules-closure: tweak readme
Date: Tue, 12 Jan 2021 09:19:19 +0000
Message-ID: <109094.patch.825f5a008e4d@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094/commits/825f5a008e4d937a0fee2822e58662d6ada55c18
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/copy-modules-closure/README.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/kernel/copy-modules-closure/README.md b/pkgs/build-support/kernel/copy-modules-closure/README.md
index 80613378e619..2fa097da8d34 100644
--- a/pkgs/build-support/kernel/copy-modules-closure/README.md
+++ b/pkgs/build-support/kernel/copy-modules-closure/README.md
@@ -2,8 +2,8 @@
 
 # What?
 
-This program, when passed a set of kernel modules as arguments, computes the closure of these. It then copies all modules from that closure to a new location. That means that all modules that are required for the given ones to work will be contained in the generated closure.
-It also copies required firmware and generates an "insmod-list" file, which records the modules in the closure.
+This program computes the closure of the linux kernel modules passed on the command line. It then copies all modules in that closure to a new location. That means that all modules that are required for the given ones to work will be contained in the generated output.
+It also copies required firmware and generates an "insmod-list" file, which records all modules in the closure.
 
 # Why?
 
