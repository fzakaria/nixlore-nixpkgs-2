From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] linux/hardened/patches/6.1: 6.1.24-hardened2 -> 6.1.25-hardened1
Date: Thu, 27 Apr 2023 10:03:52 +0000
Message-ID: <228495.patch.016ef62ed225@nixpkgs.nixlore.dev>
In-Reply-To: <228495@nixpkgs.nixlore.dev>
References: <228495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228495/commits/016ef62ed22586d623524441571acb10aad04c7f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f02834f9027c8b1a15cb59c81ccfffff810b9c5)
---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 57356b99e6c0..ae97f9dd60d1 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -51,12 +51,12 @@
     },
     "6.1": {
         "patch": {
-            "extra": "-hardened2",
-            "name": "linux-hardened-6.1.24-hardened2.patch",
-            "sha256": "1bjcjq0gqvhknryq97qj1a6q3fi71pql23knvs0c42k4vknfih9q",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.1.24-hardened2/linux-hardened-6.1.24-hardened2.patch"
+            "extra": "-hardened1",
+            "name": "linux-hardened-6.1.25-hardened1.patch",
+            "sha256": "1s9fx4nznmabg7b19qm7nwhpgdvin4f2gxd8f27zh7anbv9na4x7",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.1.25-hardened1/linux-hardened-6.1.25-hardened1.patch"
         },
-        "sha256": "0135aj8asplpxqr48hwdmwynx8n8hzhdgh55yl8r0n1kivisgrma",
-        "version": "6.1.24"
+        "sha256": "149h95r5msvqah868zd36y92ls9h41cr1rb5vzinl20mxdn46wnb",
+        "version": "6.1.25"
     }
 }
