From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] thunderbird: 78.x -> 91.x
Date: Sun, 31 Oct 2021 06:44:32 +0000
Message-ID: <143942.patch.440d437c82ac@nixpkgs.nixlore.dev>
In-Reply-To: <143942@nixpkgs.nixlore.dev>
References: <143942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143942/commits/440d437c82acd4141cf05bdb2c6e81505ef4c85d
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.. as we consider 78.x insecure.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 683acfa23fe0..5e19215657fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26799,7 +26799,7 @@ in
 
   thonny = callPackage ../applications/editors/thonny { };
 
-  thunderbird = thunderbird-78;
+  thunderbird = thunderbird-91;
 
   thunderbird-78 = callPackage ../applications/networking/mailreaders/thunderbird {
     # Using older Rust for workaround:
