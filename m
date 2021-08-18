From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaformatter: add meta.mainProgram
Date: Wed, 18 Aug 2021 16:23:52 +0000
Message-ID: <134669.patch.7849715e2257@nixpkgs.nixlore.dev>
In-Reply-To: <134669@nixpkgs.nixlore.dev>
References: <134669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134669/commits/7849715e225728529035fb79c2109642c07d7fbe
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/luaformatter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/luaformatter/default.nix b/pkgs/development/tools/luaformatter/default.nix
index 064ef8453d25..2745e7e01b13 100644
--- a/pkgs/development/tools/luaformatter/default.nix
+++ b/pkgs/development/tools/luaformatter/default.nix
@@ -26,5 +26,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/koihik/luaformatter";
     license = licenses.asl20;
     maintainers = with maintainers; [ figsoda ];
+    mainProgram = "lua-format";
   };
 }
