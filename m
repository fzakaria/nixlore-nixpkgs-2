From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraria-server: ofborg test 2
Date: Tue, 08 Mar 2022 10:05:17 +0000
Message-ID: <163297.patch.84bd445f18df@nixpkgs.nixlore.dev>
In-Reply-To: <163297@nixpkgs.nixlore.dev>
References: <163297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163297/commits/84bd445f18dfe9b59e487b33c578f84dc9105c65
X-GitHub-Login: KrokodileGlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/terraria-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/terraria-server/default.nix b/pkgs/games/terraria-server/default.nix
index e66210eab8e3..8831957be0d3 100644
--- a/pkgs/games/terraria-server/default.nix
+++ b/pkgs/games/terraria-server/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    # 1
+    # 2
     mkdir -p $out/bin
     cp -r Linux $out/
     chmod +x "$out/Linux/TerrariaServer.bin.x86_64"
