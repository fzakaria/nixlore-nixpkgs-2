From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/system/datefudge/default.nix
Date: Tue, 28 Jul 2020 00:46:12 +0000
Message-ID: <94045.patch.1f0378fee718@nixpkgs.nixlore.dev>
In-Reply-To: <94045@nixpkgs.nixlore.dev>
References: <94045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94045/commits/1f0378fee71814446513b563e7f49fb5ffe47ecc
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/datefudge/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/datefudge/default.nix b/pkgs/tools/system/datefudge/default.nix
index 4e04f828b34b..079b6b694360 100644
--- a/pkgs/tools/system/datefudge/default.nix
+++ b/pkgs/tools/system/datefudge/default.nix
@@ -9,6 +9,7 @@ stdenv.mkDerivation rec {
     rev = "debian/${version}";
     sha256 = "1nh433yx4y4djp0bs6aawqbwk7miq7fsbs9wpjlyh2k9dvil2lrm";
   };
+
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = [ coreutils ];
