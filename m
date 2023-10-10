From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nitrokey-app: specify license
Date: Tue, 10 Oct 2023 07:26:17 +0000
Message-ID: <260163.patch.77125117652d@nixpkgs.nixlore.dev>
In-Reply-To: <260163@nixpkgs.nixlore.dev>
References: <260163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260163/commits/77125117652d7f1e33426b58f23af4104e682248
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nitrokey-app/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/nitrokey-app/default.nix b/pkgs/tools/security/nitrokey-app/default.nix
index d48047a7b1c6..dd8dc363788e 100644
--- a/pkgs/tools/security/nitrokey-app/default.nix
+++ b/pkgs/tools/security/nitrokey-app/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
        See https://www.nitrokey.com/ for more information.
     '';
     homepage         = "https://github.com/Nitrokey/nitrokey-app";
-    license          = licenses.gpl3;
+    license          = licenses.gpl3Plus;
     maintainers      = with maintainers; [ kaiha panicgh ];
   };
 }
