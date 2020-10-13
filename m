From: "toastal" <toastal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] v0.022
Date: Tue, 13 Oct 2020 06:45:04 +0000
Message-ID: <100386.patch.012890388bb6@nixpkgs.nixlore.dev>
In-Reply-To: <100386@nixpkgs.nixlore.dev>
References: <100386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100386/commits/012890388bb6533fd8fc397c2076e2b1bc8bfc9e
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/julia-mono/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/julia-mono/default.nix b/pkgs/data/fonts/julia-mono/default.nix
index 01cf58cb5bcd..485693103664 100644
--- a/pkgs/data/fonts/julia-mono/default.nix
+++ b/pkgs/data/fonts/julia-mono/default.nix
@@ -1,11 +1,11 @@
 { lib, fetchzip }:
 
 let
-  version = "0.021";
+  version = "0.022";
 in fetchzip {
   name = "JuliaMono-${version}";
   url = "https://github.com/cormullion/juliamono/releases/download/v${version}/JuliaMono.zip";
-  sha256 = "0i22p4frsnba2k7q5sj84mscxjfcbpf0v1gycd4qx7yp6pwmdlmy";
+  sha256 = "1v4a9qbvjlszamvqrj0g65z1nhahfmf1fzkgjwzkmsrdqn909dic";
 
   postFetch = ''
     mkdir -p $out/share/fonts/truetype
