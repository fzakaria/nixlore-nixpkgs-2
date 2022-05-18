From: "asrar" <aszenz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update mailspring to 1.10.3
Date: Wed, 18 May 2022 09:05:35 +0000
Message-ID: <173475.patch.0c34c58035ed@nixpkgs.nixlore.dev>
In-Reply-To: <173475@nixpkgs.nixlore.dev>
References: <173475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173475/commits/0c34c58035ed152d7303e588a577be9c9d78bbfc
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/mailspring/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
index b522b5190639..7e3021d12425 100644
--- a/pkgs/applications/networking/mailreaders/mailspring/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailspring/default.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mailspring";
-  version = "1.10.2";
+  version = "1.10.3";
 
   src = fetchurl {
     url = "https://github.com/Foundry376/Mailspring/releases/download/${version}/mailspring-${version}-amd64.deb";
-    sha256 = "sha256-6KHhkmHWhj/AgECYqNuJ0iSPEYyuBDac/3fW6J0fgTg=";
+    sha256 = "sha256-1g7xn41d1jjjbyg0r5vqjqv6csidgkkcz5bfa3g9n0j1liwqlzgq";
   };
 
   nativeBuildInputs = [
