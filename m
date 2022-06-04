From: "booklearner" <hey@booklearner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alps: `2022-03-01` -> `2022-06-03`
Date: Sat, 04 Jun 2022 19:33:07 +0000
Message-ID: <176282.patch.b7717516d4a0@nixpkgs.nixlore.dev>
In-Reply-To: <176282@nixpkgs.nixlore.dev>
References: <176282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176282/commits/b7717516d4a0d0c241fac66fc3d3df27e69cfa21
X-GitHub-Login: booklearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/alps/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/alps/default.nix b/pkgs/servers/alps/default.nix
index 8b2a605261b4..2d842165d11d 100644
--- a/pkgs/servers/alps/default.nix
+++ b/pkgs/servers/alps/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "alps";
-  version = "2022-03-01";
+  version = "2022-06-03";
 
   src = fetchFromSourcehut {
     owner = "~migadu";
     repo = "alps";
-    rev = "f4523b51af0787795973b403b978ff74737a47ef";
-    hash = "sha256-un1RGIABFhHKeXPXtLnGayyoGzfo5PZc8VBSHA0PAaw=";
+    rev = "9cb23b09975e95f6a5952e3718eaf471c3e3510f";
+    hash = "sha256-BUV1/BRIXHEf2FU1rdmNgueo8KSUlMKbIpAg2lFs3hA=";
   };
 
-  vendorSha256 = "sha256-Vg0k+YSMg6Ree/jkVV2VQ8RbSbQFUhmUN2MeTBxPeLo=";
+  vendorSha256 = "sha256-cpY+lYM/nAX3nUaFknrRAavxDk8UDzJkoqFjJ1/KWeg=";
 
   proxyVendor = true;
 
@@ -19,6 +19,6 @@ buildGoModule rec {
     description = "A simple and extensible webmail.";
     homepage = "https://git.sr.ht/~migadu/alps";
     license = licenses.mit;
-    maintainers = with maintainers; [ gordias ];
+    maintainers = with maintainers; [ gordias booklearner ];
   };
 }
