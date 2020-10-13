From: "toastal" <toastal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] v0.021
Date: Tue, 13 Oct 2020 06:45:02 +0000
Message-ID: <100386.patch.16dff0f9677a@nixpkgs.nixlore.dev>
In-Reply-To: <100386@nixpkgs.nixlore.dev>
References: <100386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100386/commits/16dff0f9677a59b929fea13a65138a7fa64a2000
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/julia-mono/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/julia-mono/default.nix b/pkgs/data/fonts/julia-mono/default.nix
index 3b808b21a9f9..01cf58cb5bcd 100644
--- a/pkgs/data/fonts/julia-mono/default.nix
+++ b/pkgs/data/fonts/julia-mono/default.nix
@@ -1,11 +1,11 @@
 { lib, fetchzip }:
 
 let
-  version = "0.020";
+  version = "0.021";
 in fetchzip {
   name = "JuliaMono-${version}";
   url = "https://github.com/cormullion/juliamono/releases/download/v${version}/JuliaMono.zip";
-  sha256 = "001hf5jp0bvdhkqc774msnciipc36qj4zqqwznmj8cjan2y2jzvp";
+  sha256 = "0i22p4frsnba2k7q5sj84mscxjfcbpf0v1gycd4qx7yp6pwmdlmy";
 
   postFetch = ''
     mkdir -p $out/share/fonts/truetype
