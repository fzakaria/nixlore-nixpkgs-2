From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] unfs3: add src.hash
Date: Thu, 21 Jul 2022 07:58:43 +0000
Message-ID: <182309.patch.dd49b8f742ab@nixpkgs.nixlore.dev>
In-Reply-To: <182309@nixpkgs.nixlore.dev>
References: <182309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182309/commits/dd49b8f742ab78f82a5b7f30f538d9d23b50600e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unfs3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/unfs3/default.nix b/pkgs/servers/unfs3/default.nix
index 7148dc529f3f..afd1ac14970b 100644
--- a/pkgs/servers/unfs3/default.nix
+++ b/pkgs/servers/unfs3/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "unfs3";
     repo = pname;
     rev = "refs/tags/${pname}-${version}";
-    hash = "";
+    hash = "sha256-5iAriIutBhwyZVS7AG2fnkrHOI7pNAKfYv062Cy0WXw=";
   };
 
   nativeBuildInputs = [ flex bison autoreconfHook pkg-config ];
