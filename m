From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] nixos/activation/bootspec: remove SB extension example in Cue schema
Date: Mon, 09 May 2022 19:16:35 +0000
Message-ID: <172237.patch.9832e3e9b9c8@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237/commits/9832e3e9b9c88384d5c92f33bfd980ac0503e624
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/bootspec.cue | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/system/activation/bootspec.cue b/nixos/modules/system/activation/bootspec.cue
index ad21ffcd28f9..3fc9ca381df7 100644
--- a/nixos/modules/system/activation/bootspec.cue
+++ b/nixos/modules/system/activation/bootspec.cue
@@ -12,12 +12,6 @@
 	extensions?: {...}
 }
 
-#SecureBootExtensions: #V1 & {
-	extensions: {
-		osRelease: string
-	}
-}
-
 Document: {
 	v1: #V1
 }
