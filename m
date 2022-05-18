From: "asrar" <aszenz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix hash
Date: Wed, 18 May 2022 09:05:36 +0000
Message-ID: <173475.patch.6ff6449d88de@nixpkgs.nixlore.dev>
In-Reply-To: <173475@nixpkgs.nixlore.dev>
References: <173475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173475/commits/6ff6449d88deb7f425d0a33f2ebea1371150ded3
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/mailspring/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
index 7e3021d12425..4bc80b84b847 100644
--- a/pkgs/applications/networking/mailreaders/mailspring/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailspring/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/Foundry376/Mailspring/releases/download/${version}/mailspring-${version}-amd64.deb";
-    sha256 = "sha256-1g7xn41d1jjjbyg0r5vqjqv6csidgkkcz5bfa3g9n0j1liwqlzgq";
+    sha256 = "sha256-+H2KeaRBApveUG6Vz+Z8LWpmNpZ4lwyeX1LK0AKx/bw=";
   };
 
   nativeBuildInputs = [
