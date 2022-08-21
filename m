From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thunderbird-bin-102: fix alias
Date: Sun, 21 Aug 2022 13:09:03 +0000
Message-ID: <187740.patch.7ab4ab7f59a6@nixpkgs.nixlore.dev>
In-Reply-To: <187740@nixpkgs.nixlore.dev>
References: <187740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187740/commits/7ab4ab7f59a61687177daea6b205942fa884b6f3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was incorrectly pointing to thunderbird-bin-91.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4667662d5efc..742e3cfbb0cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30088,7 +30088,7 @@ with pkgs;
   thunderbird-bin = thunderbird-bin-91;
   thunderbird-bin-unwrapped = thunderbird-bin-91-unwrapped;
 
-  thunderbird-bin-102 = wrapThunderbird thunderbird-bin-unwrapped {
+  thunderbird-bin-102 = wrapThunderbird thunderbird-bin-102-unwrapped {
     applicationName = "thunderbird";
     pname = "thunderbird-bin";
     desktopName = "Thunderbird";
