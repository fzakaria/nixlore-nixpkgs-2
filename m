From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openimageio_1: add CVE-2023-22845, CVE-2023-24472 & CVE-2023-24473 to knownVulnerabilities
Date: Mon, 24 Apr 2023 17:35:46 +0000
Message-ID: <227986.patch.46559d5fca47@nixpkgs.nixlore.dev>
In-Reply-To: <227986@nixpkgs.nixlore.dev>
References: <227986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227986/commits/46559d5fca477f1d5ce692253be958b64abd6834
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openimageio/1.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/openimageio/1.x.nix b/pkgs/development/libraries/openimageio/1.x.nix
index 62dd3f4cc2c9..90d8df5f5a5a 100644
--- a/pkgs/development/libraries/openimageio/1.x.nix
+++ b/pkgs/development/libraries/openimageio/1.x.nix
@@ -72,6 +72,9 @@ stdenv.mkDerivation rec {
       "CVE-2022-43601"
       "CVE-2022-43602"
       "CVE-2022-43603"
+      "CVE-2023-22845"
+      "CVE-2023-24472"
+      "CVE-2023-24473"
     ];
   };
 }
