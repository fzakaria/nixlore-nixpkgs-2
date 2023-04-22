From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openimageio_1: add CVE-2023-22845, CVE-2023-24472 & CVE-2023-24473 to knownVulnerabilities
Date: Sat, 22 Apr 2023 14:59:50 +0000
Message-ID: <227632.patch.990a9d2e71e6@nixpkgs.nixlore.dev>
In-Reply-To: <227632@nixpkgs.nixlore.dev>
References: <227632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227632/commits/990a9d2e71e6b40f75bbee667aebbebe37a20a27
X-GitHub-Login: risicle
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
