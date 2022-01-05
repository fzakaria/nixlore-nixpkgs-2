From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bucklespring.src: fix sha256
Date: Wed, 05 Jan 2022 06:10:31 +0000
Message-ID: <153566.patch.e5190ed9556c@nixpkgs.nixlore.dev>
In-Reply-To: <153566@nixpkgs.nixlore.dev>
References: <153566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153566/commits/e5190ed9556c3829b9045792a1c7f9a530198066
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bucklespring/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
index ee363c5c32e5..5c66301e5628 100644
--- a/pkgs/applications/audio/bucklespring/default.nix
+++ b/pkgs/applications/audio/bucklespring/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     owner = "zevv";
     repo = pname;
     rev = version;
-    sha256 = "114dib4npb7r1z2zd1fwsx71xbf9r6psxqd7n7590cwz1w3r51mz";
+    sha256 = "sha256-XhU78NuJA81MLqsrlZYdg0YNH2IxRGp1kJHWMiNIzBs=";
   };
 
   nativeBuildInputs = [ pkg-config makeWrapper ];
