From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usql: 0.9.3 -> 0.11.9
Date: Wed, 03 Aug 2022 11:49:44 +0000
Message-ID: <185000.patch.e5d92bd6de64@nixpkgs.nixlore.dev>
In-Reply-To: <185000@nixpkgs.nixlore.dev>
References: <185000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185000/commits/e5d92bd6de64fd980d417ba41a4706cd64ac338c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/usql/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/usql/default.nix b/pkgs/applications/misc/usql/default.nix
index eec7bee309b1..2ab7dff310c1 100644
--- a/pkgs/applications/misc/usql/default.nix
+++ b/pkgs/applications/misc/usql/default.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "usql";
-  version = "0.9.3";
+  version = "0.11.9";
 
   src = fetchFromGitHub {
     owner = "xo";
     repo = "usql";
     rev = "v${version}";
-    sha256 = "sha256-NHeJSWrcX4hYBJpZu/UjQ1ZWfcUnWFCV0Meo+XveDOw=";
+    sha256 = "sha256-Y3zEknasmIpfuNoUodJ7TVDfB3Z3eUqoa7FZkUWN2ks=";
   };
 
-  vendorSha256 = "sha256-EsLLBhyOcupx5LrJyWWMu4RAGWDKo3keflyZOASKldE=";
+  vendorSha256 = "sha256-Ov3a9XMPNpPFN/rpjVbIMvgbV/gOqzpQW5B+V1Ub+F0=";
 
   buildInputs = [ unixODBC icu ];
 
