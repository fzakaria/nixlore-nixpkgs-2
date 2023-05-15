From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urbit: add sourceProvenance
Date: Mon, 15 May 2023 15:39:35 +0000
Message-ID: <232060.patch.892ed4125cd7@nixpkgs.nixlore.dev>
In-Reply-To: <232060@nixpkgs.nixlore.dev>
References: <232060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232060/commits/892ed4125cd71880afdf216771d98e2b5883242c
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index d0e1d3c5451c..389642c2e9cb 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -34,5 +34,6 @@ stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
     maintainers = [ maintainers.matthew-levan ];
     license = licenses.mit;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
