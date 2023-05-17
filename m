From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/data/fonts/intel-one-mono/default.nix
Date: Wed, 17 May 2023 17:33:49 +0000
Message-ID: <232467.patch.89a924d1659e@nixpkgs.nixlore.dev>
In-Reply-To: <232467@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467/commits/89a924d1659e180e60041952b7364ca11fee58bd
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/intel-one-mono/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
index 4b85a5ef8892..c7e5ab5ae29a 100644
--- a/pkgs/data/fonts/intel-one-mono/default.nix
+++ b/pkgs/data/fonts/intel-one-mono/default.nix
@@ -15,9 +15,6 @@ stdenvNoCC.mkDerivation rec {
     })
   ];
 
-  # Multiple packages are download in srcs folder
-  # -> need to specify where the unpack phase will `cd` into
-  # use the `srcs` folder as the Root of the unpack phase
   sourceRoot = ".";
 
   nativeBuildInputs = [
