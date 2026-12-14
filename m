From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtest86-efi: 9.3.1000 -> 11.7.2000
Date: Mon, 14 Dec 2026 00:55:21 +0000
Message-ID: <602143.patch.9fa41856c430@nixpkgs.nixlore.dev>
In-Reply-To: <602143@nixpkgs.nixlore.dev>
References: <602143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602143/commits/9fa41856c43060b57f8dd44417c3896db3711882
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/memtest86-efi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/memtest86-efi/package.nix b/pkgs/by-name/me/memtest86-efi/package.nix
index d6a1f3d4bed3..2aa9b970f043 100644
--- a/pkgs/by-name/me/memtest86-efi/package.nix
+++ b/pkgs/by-name/me/memtest86-efi/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "memtest86-efi";
-  version = "9.3.1000";
+  version = "11.7.2000";
 
   src = fetchzip {
     # We're using the Internet Archive Wayback Machine because the company developing MemTest86 has stopped providing a versioned download link for the latest version:
     # https://forums.passmark.com/memtest86/44494-version-8-1-distribution-file-is-not-versioned
-    url = "https://web.archive.org/web/20211111004725/https://www.memtest86.com/downloads/memtest86-usb.zip";
-    sha256 = "sha256-GJdZCUFw1uX4HcaaAy5QqDGNqHTFtrqla13wF7xCAaM=";
+    url = "https://web.archive.org/web/20261208203633/https://www.memtest86.com/downloads/memtest86-usb.zip";
+    hash = "sha256-oaJQyeVyZJmEmipxBNO6b/BCaRXzaAKz295vHAIJn6k=";
     stripRoot = false;
   };
 
