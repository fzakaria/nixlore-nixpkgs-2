From: "kpe" <kpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixing hash
Date: Wed, 17 May 2023 22:11:15 +0000
Message-ID: <232504.patch.9ce215945942@nixpkgs.nixlore.dev>
In-Reply-To: <232504@nixpkgs.nixlore.dev>
References: <232504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232504/commits/9ce21594594286b67c275f77f36bc8a226747488
X-GitHub-Login: kpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/bcompare/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
index b1600dfb8fe6..a6649841040e 100644
--- a/pkgs/applications/version-management/bcompare/default.nix
+++ b/pkgs/applications/version-management/bcompare/default.nix
@@ -16,7 +16,7 @@ let
 
     x86_64-darwin = fetchurl {
       url = "https://www.scootersoftware.com/files/BCompareOSX-${version}.zip";
-      hash = "sha256-HORBhCRyaDwvij79wEkL0q749CLT7ZUuIxm8TTOxkck=";
+      hash = "sha256-hUzJfUgfCuvB6ADHbsgmEXXgntm01hPnfSjwl7jI70c=";
     };
 
     aarch64-darwin = srcs.x86_64-darwin;
