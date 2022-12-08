From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Thu, 08 Dec 2022 10:28:22 +0000
Message-ID: <205126.patch.4fbb05b321c9@nixpkgs.nixlore.dev>
In-Reply-To: <205126@nixpkgs.nixlore.dev>
References: <205126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205126/commits/4fbb05b321c9015cc7268dac3632d79b8c81508b
X-GitHub-Login: kadel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/crc/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
index d5192cd4b7ae..825b20339373 100644
--- a/pkgs/applications/networking/cluster/crc/default.nix
+++ b/pkgs/applications/networking/cluster/crc/default.nix
@@ -21,7 +21,6 @@ buildGoModule rec {
   gitCommit = "a5f90a25abcacd4aa334490f0d204329abeaa691";
   modRoot = "cmd/crc";
 
-
   src = fetchFromGitHub {
     owner = "crc-org";
     repo = "crc";
@@ -43,7 +42,6 @@ buildGoModule rec {
 
   tags = [ "containers_image_openpgp" ];
 
-
   ldflags = [
     "-X github.com/crc-org/crc/pkg/crc/version.crcVersion=${version}"
     "-X github.com/crc-org/crc/pkg/crc/version.ocpVersion=${openShiftVersion}"
