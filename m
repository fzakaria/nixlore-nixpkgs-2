From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmind: add meta.mainProgram
Date: Wed, 01 Mar 2023 08:51:45 +0000
Message-ID: <218959.patch.00e9de26e7cb@nixpkgs.nixlore.dev>
In-Reply-To: <218959@nixpkgs.nixlore.dev>
References: <218959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218959/commits/00e9de26e7cbb39dcb9862c1b45c844e017ebeb4
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmind/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/xmind/default.nix b/pkgs/applications/misc/xmind/default.nix
index ff0236af5668..58b46208e510 100644
--- a/pkgs/applications/misc/xmind/default.nix
+++ b/pkgs/applications/misc/xmind/default.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation rec {
       binaryBytecode
       binaryNativeCode
     ];
+    mainProgram = "XMind";
     license = licenses.unfree;
     platforms = platforms.linux;
     maintainers = with maintainers; [ michalrus ];
