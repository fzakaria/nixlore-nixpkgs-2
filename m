From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kappanhang: correct pulseaudio dependency
Date: Tue, 15 Feb 2022 13:37:40 +0000
Message-ID: <160172.patch.80a483e8d825@nixpkgs.nixlore.dev>
In-Reply-To: <160172@nixpkgs.nixlore.dev>
References: <160172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160172/commits/80a483e8d8251571a867e3f6e591760448fd5926
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/kappanhang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/kappanhang/default.nix b/pkgs/applications/radio/kappanhang/default.nix
index a236de8d9468..bcabbd8d91e5 100644
--- a/pkgs/applications/radio/kappanhang/default.nix
+++ b/pkgs/applications/radio/kappanhang/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, pkg-config, pulseaudio }:
+{ lib, buildGoModule, fetchFromGitHub, pkg-config, libpulseaudio }:
 
 buildGoModule rec {
   pname = "kappanhang";
@@ -12,7 +12,7 @@ buildGoModule rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ pulseaudio ];
+  buildInputs = [ libpulseaudio ];
 
   vendorSha256 = "1srjngcis42wfskwfqxxj101y9xyzrans1smy53bh1c9zm856xha";
 
