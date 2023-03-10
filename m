From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmoji: mark broken
Date: Fri, 10 Mar 2023 13:58:28 +0000
Message-ID: <220489.patch.72483a1e0684@nixpkgs.nixlore.dev>
In-Reply-To: <220489@nixpkgs.nixlore.dev>
References: <220489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220489/commits/72483a1e0684b344f7e969ea0ca8a9a129983efc
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/openmoji/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
index 3a9b91deb28f..c83f920de761 100644
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -85,5 +85,7 @@ in stdenv.mkDerivation rec {
     homepage = "https://openmoji.org/";
     downloadPage = "https://github.com/hfg-gmuend/openmoji/releases";
     description = "Open-source emojis for designers, developers and everyone else";
+    # TypeError: glob is not a function
+    broken = true; # At 2023-03-10
   };
 }
