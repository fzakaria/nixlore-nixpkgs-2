From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] openclonk: mark broken
Date: Mon, 30 May 2022 20:41:12 +0000
Message-ID: <175520.patch.1fcd52532e23@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/1fcd52532e236c06f2b4803bdfe9c8b445e8d248
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openclonk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/openclonk/default.nix b/pkgs/games/openclonk/default.nix
index 9dc267032ae7..2dbdb2a8e213 100644
--- a/pkgs/games/openclonk/default.nix
+++ b/pkgs/games/openclonk/default.nix
@@ -36,6 +36,7 @@ in stdenv.mkDerivation rec {
   cmakeBuildType = "RelWithDebInfo";
 
   meta = with lib; {
+    broken = true;
     description = "Free multiplayer action game in which you control clonks, small but witty and nimble humanoid beings";
     homepage = "https://www.openclonk.org";
     license = if enableSoundtrack then licenses.unfreeRedistributable else licenses.isc;
