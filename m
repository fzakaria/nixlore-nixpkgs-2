From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] asusctl: add kravemir as maintainer
Date: Sat, 20 Nov 2021 12:02:34 +0000
Message-ID: <146751.patch.5ed2ab9d3fcd@nixpkgs.nixlore.dev>
In-Reply-To: <146751@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751/commits/5ed2ab9d3fcde56f85fa788b056b7b6ed60d1e07
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/asusctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/asusctl/default.nix b/pkgs/os-specific/linux/asusctl/default.nix
index 315a3d7fbb0f..4330b7735a5f 100644
--- a/pkgs/os-specific/linux/asusctl/default.nix
+++ b/pkgs/os-specific/linux/asusctl/default.nix
@@ -36,6 +36,6 @@ buildRustPackage rec {
     homepage = https://gitlab.com/asus-linux/asusctl;
     license = with licenses; [ mpl20 ];
     platforms = platforms.linux;
-    maintainers = with maintainers; [ bobvanderlinden  ];
+    maintainers = with maintainers; [ bobvanderlinden kravemir ];
   };
 }
