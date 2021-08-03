From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] scrolls: remove phases
Date: Tue, 03 Aug 2021 08:51:36 +0000
Message-ID: <132520.patch.1b7a0e8dbb03@nixpkgs.nixlore.dev>
In-Reply-To: <132520@nixpkgs.nixlore.dev>
References: <132520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132520/commits/1b7a0e8dbb0330ca134a155edbb4382b61b4bd5e
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/scrolls/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/scrolls/default.nix b/pkgs/games/scrolls/default.nix
index cdeab7b10d35..fad783571c5d 100644
--- a/pkgs/games/scrolls/default.nix
+++ b/pkgs/games/scrolls/default.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation {
     libpulseaudio
   ];
 
-  phases = [ "unpackPhase" "installPhase" ];
   installPhase = ''
     mkdir -p "$out/opt/Scrolls"
     cp -r ../Scrolls "$out/opt/Scrolls/"
