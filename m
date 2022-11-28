From: "Sam" <ssaammp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix link to firefox policy list
Date: Mon, 28 Nov 2022 23:04:09 +0000
Message-ID: <203527.patch.1cd4bd1180bc@nixpkgs.nixlore.dev>
In-Reply-To: <203527@nixpkgs.nixlore.dev>
References: <203527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203527/commits/1cd4bd1180bc78d62d354d95fe37369c1fe170ae
X-GitHub-Login: 44100hertz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quote at the end of the URL was preventing the link from working.
---
 nixos/modules/programs/firefox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 76e6c1a553f3..64b537972d16 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -40,7 +40,7 @@ in {
       description = mdDoc ''
         Group policies to install.
 
-        See [Mozilla's documentation](https://github.com/mozilla/policy-templates/blob/master/README.md")
+        See [Mozilla's documentation](https://github.com/mozilla/policy-templates/blob/master/README.md)
         for a list of available options.
 
         This can be used to install extensions declaratively! Check out the
