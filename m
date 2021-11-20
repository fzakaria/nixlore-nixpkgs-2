From: "Shikanime Deva" <deva.shikanime@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.dbt: remove dangling maturin
Date: Sat, 20 Nov 2021 15:56:33 +0000
Message-ID: <146767.patch.f1f250b524af@nixpkgs.nixlore.dev>
In-Reply-To: <146767@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767/commits/f1f250b524af402329a0a7a7b91d08324403fd0f
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c8eeee8d64be..8e536a4a7313 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5189,8 +5189,6 @@ in {
 
   mautrix-appservice = self.mautrix; # alias 2019-12-28
 
-  maturin = callPackage ../development/python-modules/maturin { };
-
   maxcube-api = callPackage ../development/python-modules/maxcube-api { };
 
   maxminddb = callPackage ../development/python-modules/maxminddb { };
