From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mumble: fix checksum
Date: Wed, 10 Feb 2021 07:19:59 +0000
Message-ID: <112624.patch.7e82b864bacf@nixpkgs.nixlore.dev>
In-Reply-To: <112624@nixpkgs.nixlore.dev>
References: <112624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112624/commits/7e82b864bacfd0b9dfdd9244b856c43d3580cc3d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8da44a027de79159acc5e1340366f32f4b56aa80)
---
 pkgs/applications/networking/mumble/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 11cf81c37933..512f15b7bcb3 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -140,7 +140,7 @@ let
       owner = "mumble-voip";
       repo = "mumble";
       rev = version;
-      sha256 = "0sc3wv2lqgk62wyy7gqs87kg79v3lambh0h7wpg5x1vfvsh0c6jf";
+      sha256 = "sha256-njovShQpW0JNeeE8VugdmGzDk3fKG8/fcJoBgdyTZug=";
       fetchSubmodules = true;
     };
   };
