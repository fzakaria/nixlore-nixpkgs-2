From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/radio/srsran/default.nix
Date: Mon, 14 Mar 2022 21:29:06 +0000
Message-ID: <164167.patch.0fdf618fdb37@nixpkgs.nixlore.dev>
In-Reply-To: <164167@nixpkgs.nixlore.dev>
References: <164167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164167/commits/0fdf618fdb37402d8ef937a03f2e73b1e4588ba3
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/srsran/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/srsran/default.nix b/pkgs/applications/radio/srsran/default.nix
index d69f26d351bb..dc7ae777df71 100644
--- a/pkgs/applications/radio/srsran/default.nix
+++ b/pkgs/applications/radio/srsran/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-uJv8khevp7g2p4zT6bkrut67kvMu+fuL1VHDDit0viw=";
   };
 
-  nativeBuildInputs = [cmake pkg-config];
+  nativeBuildInputs = [ cmake pkg-config ];
 
   buildInputs = [
     fftwFloat
