From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/php-packages/uv/default.nix
Date: Sat, 17 Jun 2023 21:19:42 +0000
Message-ID: <238329.patch.29c09a204b62@nixpkgs.nixlore.dev>
In-Reply-To: <238329@nixpkgs.nixlore.dev>
References: <238329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238329/commits/29c09a204b6296f3e8f7f8be095fcd999da3bb8f
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/uv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/uv/default.nix b/pkgs/development/php-packages/uv/default.nix
index 83d4b8e3a076..d681113ec6bc 100644
--- a/pkgs/development/php-packages/uv/default.nix
+++ b/pkgs/development/php-packages/uv/default.nix
@@ -8,7 +8,7 @@ buildPecl rec {
     owner = "amphp";
     repo = "ext-uv";
     rev = "v${version}";
-    sha256 = "sha256-RYb7rszHbdTLfBi66o9hVkFwX+7RlcxH5PAw5frjpFg=";
+    hash = "sha256-RYb7rszHbdTLfBi66o9hVkFwX+7RlcxH5PAw5frjpFg=";
   };
 
   buildInputs = [ libuv ];
