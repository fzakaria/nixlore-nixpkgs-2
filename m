From: "Alexandre Acebedo" <alexandre.acebedo@qorvo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailspring: add libappindicator
Date: Sun, 04 Dec 2022 22:22:45 +0000
Message-ID: <204547.patch.08e041d8faeb@nixpkgs.nixlore.dev>
In-Reply-To: <204547@nixpkgs.nixlore.dev>
References: <204547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204547/commits/08e041d8faeb7c5133a852d5bb11e8f8f0b7d9d6
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/mailspring/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
index 07de3be99651..9e5dab937476 100644
--- a/pkgs/applications/networking/mailreaders/mailspring/default.nix
+++ b/pkgs/applications/networking/mailreaders/mailspring/default.nix
@@ -17,6 +17,7 @@
 , xorg
 , mesa
 , libdrm
+, libappindicator
 }:
 
 stdenv.mkDerivation rec {
@@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
     coreutils
     openssl
     (lib.getLib udev)
+    libappindicator
   ];
 
   unpackPhase = ''
