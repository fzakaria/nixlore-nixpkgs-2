From: "Varun Madiath" <github@madiathv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutagen: Correct license
Date: Tue, 09 May 2023 03:15:47 +0000
Message-ID: <230802.patch.4ada4b22b735@nixpkgs.nixlore.dev>
In-Reply-To: <230802@nixpkgs.nixlore.dev>
References: <230802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230802/commits/4ada4b22b735a00b40d6506c460676b9e6055e1a
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.17 onwards uses the SSPL.

Ref: https://mutagen.io/blog/building-a-robust-future-for-mutagen
---
 pkgs/tools/misc/mutagen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/mutagen/default.nix b/pkgs/tools/misc/mutagen/default.nix
index 07616169932b..3d352817cafa 100644
--- a/pkgs/tools/misc/mutagen/default.nix
+++ b/pkgs/tools/misc/mutagen/default.nix
@@ -39,6 +39,6 @@ buildGoModule rec {
     changelog = "https://github.com/mutagen-io/mutagen/releases/tag/v${version}";
     maintainers = [ maintainers.marsam ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.mit;
+    license = licenses.sspl;
   };
 }
