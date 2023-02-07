From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vassal: set mainProgram
Date: Tue, 07 Feb 2023 07:05:46 +0000
Message-ID: <215071.patch.e7f334f09d3e@nixpkgs.nixlore.dev>
In-Reply-To: <215071@nixpkgs.nixlore.dev>
References: <215071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215071/commits/e7f334f09d3e0432c323c6a3cdcc5351f084b46e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f94eff79c7131c3bec8480a181a729bc7f8a8bd)
---
 pkgs/games/vassal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/vassal/default.nix b/pkgs/games/vassal/default.nix
index fd3df36bdb51..4e8277b4592d 100644
--- a/pkgs/games/vassal/default.nix
+++ b/pkgs/games/vassal/default.nix
@@ -37,5 +37,6 @@ stdenv.mkDerivation rec {
       license = licenses.lgpl21Only;
       maintainers = with maintainers; [ tvestelind ];
       platforms = platforms.unix;
+      mainProgram = "vassal";
   };
 }
