From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] garage: point garage to garage_0_9
Date: Tue, 10 Oct 2023 16:18:01 +0000
Message-ID: <260255.patch.8a03cc715716@nixpkgs.nixlore.dev>
In-Reply-To: <260255@nixpkgs.nixlore.dev>
References: <260255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260255/commits/8a03cc71571620726911eafb71a1d597cf30aa1b
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unversioned version should always point to the latest version.
---
 pkgs/tools/filesystems/garage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 7e89d8ea9c26..fe72905d0fbe 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -104,5 +104,5 @@ rec {
 
   garage_0_9 = garage_0_9_0;
 
-  garage = garage_0_8;
+  garage = garage_0_9;
 }
