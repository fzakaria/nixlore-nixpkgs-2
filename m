From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Create a GAMES/LGAMES tag
Date: Tue, 19 Apr 2022 03:00:01 +0000
Message-ID: <169267.patch.be73d666287c@nixpkgs.nixlore.dev>
In-Reply-To: <169267@nixpkgs.nixlore.dev>
References: <169267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169267/commits/be73d666287ccf7ab7e6c1fed477ef47f078cd05
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0faf57c85641..ab37a0d43934 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31101,6 +31101,8 @@ with pkgs;
 
   keeperrl = callPackage ../games/keeperrl { };
 
+  ### GAMES/LGAMES
+
   lbreakout2 = callPackage ../games/lgames/lbreakout2 { };
 
   ltris = callPackage ../games/lgames/ltris { };
