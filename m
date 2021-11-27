From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] linux_latest-libre: 19204 -> 19299
Date: Sat, 27 Nov 2021 02:38:45 +0000
Message-ID: <147559.patch.6d511393be47@nixpkgs.nixlore.dev>
In-Reply-To: <147559@nixpkgs.nixlore.dev>
References: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559/commits/6d511393be47015d94623910ba1f8e4aaa99a226
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbc1ca03451abe37ad863c5ce8b0c4fd4d3faa61)
---
 pkgs/os-specific/linux/kernel/linux-libre.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
index 1e1382f86a42..ff40cf6bb795 100644
--- a/pkgs/os-specific/linux/kernel/linux-libre.nix
+++ b/pkgs/os-specific/linux/kernel/linux-libre.nix
@@ -1,8 +1,8 @@
 { stdenv, lib, fetchsvn, linux
 , scripts ? fetchsvn {
     url = "https://www.fsfla.org/svn/fsfla/software/linux-libre/releases/branches/";
-    rev = "19204";
-    sha256 = "1cxg2bslskjby11mxqv71w701217i1s9yj73ih3hjzxs6hkv9r0v";
+    rev = "19299";
+    sha256 = "1sqygvk81p0wfssjswz4hg2mqx9ak8a515rdzwf1a7n728sway7l";
   }
 , ...
 }:
