From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] dns-root-data: add license
Date: Wed, 02 Nov 2022 22:54:39 +0000
Message-ID: <199244.patch.4b55ceddca89@nixpkgs.nixlore.dev>
In-Reply-To: <199244@nixpkgs.nixlore.dev>
References: <199244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199244/commits/4b55ceddca8926d1ba0cf9c94f0dbca6c5d6b23e
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/dns-root-data/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/misc/dns-root-data/default.nix b/pkgs/data/misc/dns-root-data/default.nix
index e09ff07a9e84..abf945e9df55 100644
--- a/pkgs/data/misc/dns-root-data/default.nix
+++ b/pkgs/data/misc/dns-root-data/default.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "DNS root data including root zone and DNSSEC key";
     maintainers = with maintainers; [ fpletz vcunat ];
+    license = licenses.gpl3Plus;
   };
 }
