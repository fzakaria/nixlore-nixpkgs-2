From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/misc/eget/default.nix
Date: Wed, 20 Jul 2022 03:34:44 +0000
Message-ID: <182166.patch.e79d61aacfe7@nixpkgs.nixlore.dev>
In-Reply-To: <182166@nixpkgs.nixlore.dev>
References: <182166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182166/commits/e79d61aacfe725e5c5869289ae98c952f563a2fb
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
