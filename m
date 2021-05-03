From: "Tal Walter" <talw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/cereal/default.nix
Date: Mon, 03 May 2021 07:48:17 +0000
Message-ID: <121574.patch.32dbee65c1d7@nixpkgs.nixlore.dev>
In-Reply-To: <121574@nixpkgs.nixlore.dev>
References: <121574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121574/commits/32dbee65c1d70832ae1cc15f914f6b151c0b772a
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/cereal/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/cereal/default.nix b/pkgs/development/libraries/cereal/default.nix
index 8fb47ecb84b0..958a92dec34e 100644
--- a/pkgs/development/libraries/cereal/default.nix
+++ b/pkgs/development/libraries/cereal/default.nix
@@ -19,8 +19,7 @@ stdenv.mkDerivation rec {
     # consequences, depending on the context within which this manifests.
     (fetchpatch {
       name = "CVE-2020-11105.patch";
-      url =
-        "https://github.com/USCiLab/cereal/commit/3e8b9cab82dc4a596dc3bcfe7437946395ad782b.patch";
+      url = "https://github.com/USCiLab/cereal/commit/f27c12d491955c94583512603bf32c4568f20929.patch";
       sha256 = "CIkbJ7bAN0MXBhTXQdoQKXUmY60/wQvsdn99FaWt31w=";
     })
   ];
