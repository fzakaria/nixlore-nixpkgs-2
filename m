From: "Skyler" <skyler3665@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lavat: replace fetchFromGitHub "sha256" with generic "hash" argument
Date: Mon, 17 Oct 2022 10:25:04 +0000
Message-ID: <196393.patch.dd8c5e5f701e@nixpkgs.nixlore.dev>
In-Reply-To: <196393@nixpkgs.nixlore.dev>
References: <196393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196393/commits/dd8c5e5f701e72ca46f285343a30fb0e7991f23a
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lavat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/lavat/default.nix b/pkgs/tools/misc/lavat/default.nix
index 66b9372c5b76..f63bfdffa335 100644
--- a/pkgs/tools/misc/lavat/default.nix
+++ b/pkgs/tools/misc/lavat/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     owner = "AngelJumbo";
     repo = "lavat";
     rev = "v${version}";
-    sha256 = "sha256-xDjqKhwoaqCqo7tkpcEe2MBEpVTJUOpKtu7Fi9aPOPo=";
+    hash = "sha256-xDjqKhwoaqCqo7tkpcEe2MBEpVTJUOpKtu7Fi9aPOPo=";
   };
 
   installPhase = ''
