From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update platforms
Date: Fri, 22 Jul 2022 14:27:45 +0000
Message-ID: <182475.patch.fbba19048641@nixpkgs.nixlore.dev>
In-Reply-To: <182475@nixpkgs.nixlore.dev>
References: <182475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182475/commits/fbba19048641404a7e3ff5f67f6b55e42db8de3f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 949be961772464ec98babd9aba9c57aaac2de14a)
---
 pkgs/tools/misc/eget/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/eget/default.nix b/pkgs/tools/misc/eget/default.nix
index 05b1e21eb847..d30fb5869886 100644
--- a/pkgs/tools/misc/eget/default.nix
+++ b/pkgs/tools/misc/eget/default.nix
@@ -43,7 +43,7 @@ buildGoModule rec {
     description = "Easily install prebuilt binaries from GitHub";
     homepage = "https://github.com/zyedidia/eget";
     license = licenses.mit;
-    platforms = platforms.unix;
+    platforms = platforms.all;
     maintainers = with maintainers; [ zendo ];
   };
 }
