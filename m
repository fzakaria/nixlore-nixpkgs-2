From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/misc/eget/default.nix
Date: Fri, 22 Jul 2022 14:27:46 +0000
Message-ID: <182475.patch.6923ca30eb5a@nixpkgs.nixlore.dev>
In-Reply-To: <182475@nixpkgs.nixlore.dev>
References: <182475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182475/commits/6923ca30eb5a293cb4203b91fadb6f18de1ead39
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e79d61aacfe725e5c5869289ae98c952f563a2fb)
---
 pkgs/tools/misc/eget/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/eget/default.nix b/pkgs/tools/misc/eget/default.nix
index d30fb5869886..f9337c580edd 100644
--- a/pkgs/tools/misc/eget/default.nix
+++ b/pkgs/tools/misc/eget/default.nix
@@ -43,7 +43,6 @@ buildGoModule rec {
     description = "Easily install prebuilt binaries from GitHub";
     homepage = "https://github.com/zyedidia/eget";
     license = licenses.mit;
-    platforms = platforms.all;
     maintainers = with maintainers; [ zendo ];
   };
 }
