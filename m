From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "shadowsocks-v2ray-plugin: mark as broken"
Date: Tue, 16 May 2023 08:57:07 +0000
Message-ID: <232189.patch.248f00541ddd@nixpkgs.nixlore.dev>
In-Reply-To: <232189@nixpkgs.nixlore.dev>
References: <232189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232189/commits/248f00541dddec8c53aaf5b98c43e9bb713ca19d
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix b/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
index 2e560fe40bde..24aaebe9d02c 100644
--- a/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
+++ b/pkgs/tools/networking/shadowsocks-v2ray-plugin/default.nix
@@ -23,7 +23,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = [ maintainers.ahrzb ];
     mainProgram = "v2ray-plugin";
-    broken = true; # build fails with go > 1.17
   };
 }
 
