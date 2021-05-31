From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <musfay@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qdl: fix checks
Date: Mon, 31 May 2021 12:21:14 +0000
Message-ID: <125078.patch.269ed00bfd8d@nixpkgs.nixlore.dev>
In-Reply-To: <125078@nixpkgs.nixlore.dev>
References: <125078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125078/commits/269ed00bfd8d7307dbb51016df0ef7071d4f1afa
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qdl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/qdl/default.nix b/pkgs/tools/misc/qdl/default.nix
index 58ac6b52dcf2..5d12e0fd9fc5 100644
--- a/pkgs/tools/misc/qdl/default.nix
+++ b/pkgs/tools/misc/qdl/default.nix
@@ -1,5 +1,5 @@
-{ lib 
-, stdenv 
+{ lib
+, stdenv
 , fetchFromGitHub
 , libxml2
 , libudev
