From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] mozc: add missing licenses
Date: Sun, 27 Aug 2023 03:32:36 +0000
Message-ID: <251706.patch.8f44ebb61095@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/8f44ebb61095a96c24501bb5f4ffe4af8d3ad3b3
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mozc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
index c93f726cc1fac..e2e11946404a1 100644
--- a/pkgs/development/libraries/mozc/default.nix
+++ b/pkgs/development/libraries/mozc/default.nix
@@ -231,7 +231,9 @@ buildBazelPackage {
       gpl2Only # mozcdic-ut-alt-cannadic.txt
       gpl2Plus # mozcdic-ut-skk-jisyo.txt
       mit # wil
+      naist-2003 # IPAdic
       publicDomain # src/data/test/stress_test, mozcdic-ut-place-names.txt, jp-zip-codes, Okinawa dictionary
+      unicode-30 # src/data/unicode, breakpad
     ];
     maintainers = with maintainers; [ musjj ];
     platforms = platforms.linux;
