From: "Andika Demas Riyandi" <andika.riyan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove the testing phase
Date: Tue, 08 Jun 2021 16:12:58 +0000
Message-ID: <126228.patch.be72ec294fa1@nixpkgs.nixlore.dev>
In-Reply-To: <126228@nixpkgs.nixlore.dev>
References: <126228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126228/commits/be72ec294fa1d2ba0e1f5a13b9c2515a2b76e925
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sentry-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/sentry-cli/default.nix b/pkgs/development/tools/sentry-cli/default.nix
index 77573f5a9f04..884c0edfb735 100644
--- a/pkgs/development/tools/sentry-cli/default.nix
+++ b/pkgs/development/tools/sentry-cli/default.nix
@@ -20,6 +20,7 @@ rustPlatform.buildRustPackage rec {
     rev = version;
     sha256 = "sha256-ivQBn5GGb64Jq0gpywAg20309QQMpasg/Bu5sHKj02Y=";
   };
+  doCheck = false;
 
   # Needed to get openssl-sys to use pkgconfig.
   OPENSSL_NO_VENDOR = 1;
