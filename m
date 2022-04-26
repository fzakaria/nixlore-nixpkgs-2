From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Updated zip hash
Date: Tue, 26 Apr 2022 16:28:02 +0000
Message-ID: <170443.patch.d2e958117b4b@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/d2e958117b4b845a0869e25ab323c009c9ed7e23
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/unwrapped.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ue5/unwrapped.nix b/pkgs/games/ue5/unwrapped.nix
index adc367095829..8f54a91bc44d 100644
--- a/pkgs/games/ue5/unwrapped.nix
+++ b/pkgs/games/ue5/unwrapped.nix
@@ -40,7 +40,7 @@ in stdenv.mkDerivation rec {
   src = requireFile {
     name = "${sourceRoot}.zip";
     url = "https://github.com/EpicGames/UnrealEngine/releases/tag/${version}-release";
-    sha256 = "1v2rlq8fv95lk4g6r0a4yx47wz9y1ygas1pq71wf4df4y865nm09";
+    sha256 = "062y2cgxj4q8h7vw7a4rv314amhibvlkrcjk02bgy7ld7xpnwa8w";
   };
 
   buildInputs = [ dotnetPackages.Nuget ];
