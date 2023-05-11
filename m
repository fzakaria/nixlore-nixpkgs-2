From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] sniproxy: render homepage visible in the nix expression
Date: Thu, 11 May 2023 13:20:17 +0000
Message-ID: <231290.patch.46a7e1d394e1@nixpkgs.nixlore.dev>
In-Reply-To: <231290@nixpkgs.nixlore.dev>
References: <231290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231290/commits/46a7e1d394e1dd2f7bf4f26543096e607f6b14fa
X-GitHub-Login: m9tdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f83d8d46cb19db5eaafe8434411d8d2e54d301c2)
---
 pkgs/applications/networking/sniproxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sniproxy/default.nix b/pkgs/applications/networking/sniproxy/default.nix
index c93ca42db258..8d2b619ab718 100644
--- a/pkgs/applications/networking/sniproxy/default.nix
+++ b/pkgs/applications/networking/sniproxy/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ gettext libev pcre udns ];
 
   meta = with lib; {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/dlundquist/sniproxy";
     description = "Transparent TLS and HTTP layer 4 proxy with SNI support";
     license = licenses.bsd2;
     maintainers = with maintainers; [ womfoo raitobezarius ];
