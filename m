From: "guillaumecherel" <6168820+guillaumecherel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/networking/mailreaders/mblaze/default.nix
Date: Fri, 07 Aug 2020 17:17:42 +0000
Message-ID: <94881.patch.e9d4b68fdc43@nixpkgs.nixlore.dev>
In-Reply-To: <94881@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881/commits/e9d4b68fdc43af8e85868ae589eda51ce088c3e8
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/mailreaders/mblaze/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
index 4e5f15f459fe..44382516d638 100644
--- a/pkgs/applications/networking/mailreaders/mblaze/default.nix
+++ b/pkgs/applications/networking/mailreaders/mblaze/default.nix
@@ -31,8 +31,7 @@ stdenv.mkDerivation rec {
     # wrapper breaks this behaviour. The following wrappers preserve it.
 
     mkdir -p $out/wrapped
-    for x in mcom mbnc mfwd mrep
-    do
+    for x in mcom mbnc mfwd mrep; do
       mv $out/bin/$x $out/wrapped
       makeWrapper $out/wrapped/$x $out/bin/$x \
         --argv0 $out/bin/$x \
