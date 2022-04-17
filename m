From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydron: 3.0.4 -> 3.3.5
Date: Sun, 17 Apr 2022 21:17:10 +0000
Message-ID: <169110.patch.d497bc834ea5@nixpkgs.nixlore.dev>
In-Reply-To: <169110@nixpkgs.nixlore.dev>
References: <169110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169110/commits/d497bc834ea592c3adf7d6b824447c07ca8b3020
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/hydron/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/hydron/default.nix b/pkgs/servers/hydron/default.nix
index ba163a719b10..0e62848813eb 100644
--- a/pkgs/servers/hydron/default.nix
+++ b/pkgs/servers/hydron/default.nix
@@ -2,20 +2,18 @@
 
 buildGoModule rec {
   pname = "hydron";
-  version = "3.0.4";
+  version = "3.3.5";
 
   src = fetchFromGitHub {
     owner = "bakape";
     repo = "hydron";
     rev = "v${version}";
-    sha256 = "BfMkKwz7ITEnAIMGUHlBH/Dn9yLjWKoqFWupPo1s2cs=";
+    sha256 = "0c958dsw5pq9z8n1b9q9j8y6vgiqf6mmlsf77ncb7yrlilhbrz6s";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-
-  vendorSha256 = "sha256-hvmIOCqVZTfV7EnkDUWiChynGkwTpHClMbW4LpbdAgo=";
+  vendorSha256 = "0cc8ar8p7lgg6rj76vhfp6bzrxyn5yaqjwj8i1bn0zp6sj6zcfam";
   proxyVendor = true;
-
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [ ffmpeg ];
 
   meta = with lib; {
