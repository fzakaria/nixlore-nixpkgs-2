From: "j-brn" <me@bricker.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] looking-glass-client: add j-brn to maintainers
Date: Tue, 20 Dec 2022 19:07:03 +0000
Message-ID: <207033.patch.9fa5c1f0a85f@nixpkgs.nixlore.dev>
In-Reply-To: <207033@nixpkgs.nixlore.dev>
References: <207033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207033/commits/9fa5c1f0a85f83dfa928528a33a28f063ae3858d
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/looking-glass-client/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
index 88b1c36a6d26..60808705e8dd 100644
--- a/pkgs/applications/virtualization/looking-glass-client/default.nix
+++ b/pkgs/applications/virtualization/looking-glass-client/default.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://looking-glass.io/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ alexbakker babbaj ];
+    maintainers = with maintainers; [ alexbakker babbaj j-brn ];
     platforms = [ "x86_64-linux" ];
   };
 }
