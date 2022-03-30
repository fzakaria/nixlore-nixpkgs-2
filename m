From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] tailscale: 1.20.1 -> 1.22.1
Date: Wed, 30 Mar 2022 02:22:21 +0000
Message-ID: <166351.patch.52c24b939c11@nixpkgs.nixlore.dev>
In-Reply-To: <166351@nixpkgs.nixlore.dev>
References: <166351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166351/commits/52c24b939c1151e1d443053812382499931dfa86
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed from the following commits:
* tailscale: 1.20.1 -> 1.20.2 (cherry picked from commit
  356869f27dcabb116c2f07eb8965cc0727eb8b6e)
* tailscale: 1.20.2 -> 1.20.3 (cherry picked from commit
  8804d87bd35f52f81d964061457f14a39ee861c5)
* tailscale: 1.20.3 -> 1.20.4 (cherry picked from commit
  8184cdaf46cd936279f832d37fbb74c5f328dedd)
* tailscale: 1.20.4 -> 1.22.0 (cherry picked from commit
  280aca1dfb9c67ab13ff4ed07cbf511398dea24f)
* tailscale: 1.22.0 -> 1.22.1 (cherry picked from commit
  a1d44190e97a120f20db10b5dc344902c34a5046)
---
 pkgs/servers/tailscale/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 2149f7724361..8decb2f4d296 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -2,20 +2,20 @@
 
 buildGoModule rec {
   pname = "tailscale";
-  version = "1.20.1";
+  version = "1.22.1";
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    sha256 = "sha256-n+94ipR1w63NS2tzMsJWY4oxeTBEWrp8e2gF+CTpvrI=";
+    sha256 = "sha256-VUML5GwHrRYPd9lnOZuMA3T1SfdC0rVLP5m1yf+SA0A=";
   };
 
   nativeBuildInputs = lib.optionals stdenv.isLinux [ makeWrapper ];
 
   CGO_ENABLED = 0;
 
-  vendorSha256 = "sha256-ZbOxC8J843B8BMS/ZgfSZqU1YCUoWhPqbABzWZy3DMI=";
+  vendorSha256 = "sha256-Bu0a9JI0rlsA4wvvX9Mj4+QH0ot6Jdl+t246HbXu6OA=";
 
   doCheck = false;
 
