From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] miniupnpd: 2.3.10 -> 2.3.12
Date: Sat, 12 Dec 2026 22:56:10 +0000
Message-ID: <601575.patch.2eb7caf92a23@nixpkgs.nixlore.dev>
In-Reply-To: <601575@nixpkgs.nixlore.dev>
References: <601575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601575/commits/2eb7caf92a23c76188785d8763e8c0536e00f094
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212225610.YV1nXA-S2nAsyFtdXwL_hxVKRyLo-jSQt1I_UwwqAOw@z>

Fixes CVE-2026-107159.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/mi/miniupnpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
index 866d90da10be..b63ff9b0ad1c 100644
--- a/pkgs/by-name/mi/miniupnpd/package.nix
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -48,11 +48,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "miniupnpd";
-  version = "2.3.10";
+  version = "2.3.12";
 
   src = fetchurl {
     url = "https://miniupnp.tuxfamily.org/files/miniupnpd-${version}.tar.gz";
-    sha256 = "sha256-+cNO02MvtgzSSN1Yl72YR5oQOnVoiwVsovBp5oqzKYc=";
+    hash = "sha256-f+/mToohNSMLjshaba6JhS3p+XJlAUwoS7Qe2tq02JU=";
   };
 
   buildInputs = [
