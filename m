From: "Danielle Lancashire" <dani@builds.terrible.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nomad: Default package 0.11 -> 0.12
Date: Sun, 13 Sep 2020 16:34:18 +0000
Message-ID: <97918.patch.547874b6aed6@nixpkgs.nixlore.dev>
In-Reply-To: <97918@nixpkgs.nixlore.dev>
References: <97918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97918/commits/547874b6aed6b1583db6fdfe184413ed095e2d3e
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nomad 0.12 has now reached a fairly stable point release, this means we
should now be able to bump the default pretty safely, with recent
releases bug fixes primarily targetting 0.12 exclusive features, or long
standing latent bugs.
---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b68fd797e388..9b58afbc63d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5739,7 +5739,8 @@ in
 
   noip = callPackage ../tools/networking/noip { };
 
-  nomad = nomad_0_11;
+  nomad = nomad_0_12;
+
   # Nomad never updates major go versions within a release series and is unsupported
   # on Go versions that it did not ship with. Due to historic bugs when compiled
   # with different versions we pin Go for all versions.
