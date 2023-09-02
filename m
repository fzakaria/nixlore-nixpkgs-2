From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emilua: init at 0.4.3
Date: Sat, 02 Sep 2023 21:26:30 +0000
Message-ID: <252998.patch.0f289210877d@nixpkgs.nixlore.dev>
In-Reply-To: <252998@nixpkgs.nixlore.dev>
References: <252998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252998/commits/0f289210877d73089c6dd562ef510cd0857edb51
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c21d094ea8749..958fcbef48833 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17871,7 +17871,7 @@ with pkgs;
 
   ### LUA interpreters
   emilua = callPackage ../development/interpreters/emilua { };
-  
+ 
   luaInterpreters = callPackage ./../development/interpreters/lua-5 { };
   inherit (luaInterpreters) lua5_1 lua5_2 lua5_2_compat lua5_3 lua5_3_compat lua5_4 lua5_4_compat luajit_2_1 luajit_2_0 luajit_openresty;
 
