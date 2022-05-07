From: "Ahmed Kamal" <email.ahmedkamal@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Nit, remove trailing whitespace
Date: Sat, 07 May 2022 14:24:35 +0000
Message-ID: <171954.patch.a00857983edb@nixpkgs.nixlore.dev>
In-Reply-To: <171954@nixpkgs.nixlore.dev>
References: <171954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171954/commits/a00857983edb1e0f4947e567903838047913dd36
X-GitHub-Login: kim0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/haven-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/haven-cli/default.nix b/pkgs/applications/blockchains/haven-cli/default.nix
index 93cca5a7f991..635dff4f92e9 100644
--- a/pkgs/applications/blockchains/haven-cli/default.nix
+++ b/pkgs/applications/blockchains/haven-cli/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libsodium hidapi randomx rapidjson
     protobuf
     readline easyloggingpp
-  ] 
+  ]
     ++ lib.optionals trezorSupport [ libusb1 protobuf python3 ];
 
   cmakeFlags = [
