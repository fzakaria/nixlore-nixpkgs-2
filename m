From: "William" <31864305+baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Reformat mkDictFromLibreOffice maintainer
Date: Thu, 08 Dec 2022 15:14:47 +0000
Message-ID: <205144.patch.ea85d150484f@nixpkgs.nixlore.dev>
In-Reply-To: <205144@nixpkgs.nixlore.dev>
References: <205144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205144/commits/ea85d150484ff35c79815c0b8b78d8307ae14d0d
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hunspell/dictionaries.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 592a07f39082..42457fddbd6d 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -266,6 +266,7 @@ let
     , license
     , readmeFile ? "README_${dictFileName}.txt"
     , sourceRoot ? dictFileName
+    , maintainers ? with maintainers; [ vlaci ]
     }:
     mkDict rec {
       pname = "hunspell-dict-${shortName}-libreoffice";
@@ -284,7 +285,7 @@ let
         homepage = "https://wiki.documentfoundation.org/Development/Dictionaries";
         description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
         license = license;
-        maintainers = with maintainers; [ vlaci ];
+        maintainers = maintainers;
         platforms = platforms.all;
       };
     };
