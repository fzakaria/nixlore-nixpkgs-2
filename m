From: "Marko Muler" <liber.muler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hunspellDicts.hr-hr: Init at 6.3.0.4 Add Croatian hunspell dict.
Date: Thu, 16 Jun 2022 13:07:30 +0000
Message-ID: <177880.patch.1d502c68090a@nixpkgs.nixlore.dev>
In-Reply-To: <177880@nixpkgs.nixlore.dev>
References: <177880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177880/commits/1d502c68090a6e68d182f5bb0606f9eaeab8625f
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hunspell/dictionaries.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 4f520772b750..b6c4c4e6570c 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -845,4 +845,15 @@ rec {
       platforms = platforms.all;
     };
   };
+
+  /* CROATIAN */
+
+  hr_HR = hr-hr;
+  hr-hr = mkDictFromLibreOffice {
+    shortName = "hr-hr";
+    dictFileName = "hr_HR";
+    shortDescription = "Croatian (Croatia)";
+    readmeFile = "README_hr_HR.txt";
+    license = with lib.licenses; [ gpl2Only lgpl21Only mpl11 ];
+  };
 }
