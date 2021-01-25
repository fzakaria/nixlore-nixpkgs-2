From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/games/legendary-gl/default.nix
Date: Mon, 25 Jan 2021 23:56:22 +0000
Message-ID: <110823.patch.f66079ba64af@nixpkgs.nixlore.dev>
In-Reply-To: <110823@nixpkgs.nixlore.dev>
References: <110823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110823/commits/f66079ba64af060ebf27cb3210668c272abf13b5
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/legendary-gl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
index 235dbbba0477..10fab4915aa1 100644
--- a/pkgs/games/legendary-gl/default.nix
+++ b/pkgs/games/legendary-gl/default.nix
@@ -20,6 +20,7 @@ buildPythonApplication rec {
 
   disabled = pythonOlder "3.8";
 
+  # no tests
   doCheck = false;
 
   pythonImportsCheck = [ "legendary" ];
