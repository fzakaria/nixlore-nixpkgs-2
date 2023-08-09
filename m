From: "Dominik Schrempf" <dominik.schrempf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mu: fix deprecation warning (main-program)
Date: Wed, 09 Aug 2023 19:35:30 +0000
Message-ID: <248183.patch.bea77f9a7139@nixpkgs.nixlore.dev>
In-Reply-To: <248183@nixpkgs.nixlore.dev>
References: <248183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248183/commits/bea77f9a71398ed22a900eb23477de2e7f9260bc
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mu/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/mu/default.nix b/pkgs/tools/networking/mu/default.nix
index 3259373c8603..4ed161ba355f 100644
--- a/pkgs/tools/networking/mu/default.nix
+++ b/pkgs/tools/networking/mu/default.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.djcbsoftware.nl/code/mu/";
     changelog = "https://github.com/djcb/mu/releases/tag/v${version}";
     maintainers = with maintainers; [ antono chvp peterhoeg ];
+    mainProgram = "mu";
     platforms = platforms.unix;
   };
 }
