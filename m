From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/virtualization/google-compute-engine/default.nix
Date: Wed, 28 Jul 2021 02:28:55 +0000
Message-ID: <131761.patch.342c243baebf@nixpkgs.nixlore.dev>
In-Reply-To: <131761@nixpkgs.nixlore.dev>
References: <131761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131761/commits/342c243baebf8a48592ebffc684887857478cd45
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/virtualization/google-compute-engine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
index d450f0e701da..5ca27024d130 100644
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ b/pkgs/tools/virtualization/google-compute-engine/default.nix
@@ -14,14 +14,14 @@
 }:
 
 let
-  guest-configs = stdenv.mkDerivation {
+  guest-configs = stdenv.mkDerivation rec {
     pname = "guest-configs";
     version = "20210702.00";
 
     src = fetchFromGitHub {
       owner = "GoogleCloudPlatform";
       repo = "guest-configs";
-      rev = "20210702.00";
+      rev = version;
       sha256 = "1965kdrb1ig3z4qwzvyzx1fb4282ak5vgxcvvg5k9c759pzbc5nn";
     };
 
