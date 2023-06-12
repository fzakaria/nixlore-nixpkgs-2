From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cannelloni: remove -DCMAKE_BUILD_TYPE=Release
Date: Mon, 12 Jun 2023 13:58:40 +0000
Message-ID: <237358.patch.3fdaa00460d7@nixpkgs.nixlore.dev>
In-Reply-To: <237358@nixpkgs.nixlore.dev>
References: <237358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237358/commits/3fdaa00460d722acee106cff629461511731c18f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the default
---
 pkgs/os-specific/linux/cannelloni/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/cannelloni/default.nix b/pkgs/os-specific/linux/cannelloni/default.nix
index 32809e45de7e..0a27c53eefc8 100644
--- a/pkgs/os-specific/linux/cannelloni/default.nix
+++ b/pkgs/os-specific/linux/cannelloni/default.nix
@@ -17,7 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals sctpSupport [ lksctp-tools ];
 
   cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DSCTP_SUPPORT=${lib.boolToString sctpSupport}"
   ];
 
