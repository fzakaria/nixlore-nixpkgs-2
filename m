From: "Natsu Kagami" <nki@nkagami.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heisenbridge: 1.13.1 -> 1.14.2
Date: Fri, 31 Mar 2023 14:55:12 +0000
Message-ID: <224084.patch.bd06af8182fa@nixpkgs.nixlore.dev>
In-Reply-To: <224084@nixpkgs.nixlore.dev>
References: <224084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224084/commits/bd06af8182fa4c80f2b21dcdaf57bd0bba722cf1
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/heisenbridge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/heisenbridge/default.nix b/pkgs/servers/heisenbridge/default.nix
index 1371bac15d66..8d1e0c340a70 100644
--- a/pkgs/servers/heisenbridge/default.nix
+++ b/pkgs/servers/heisenbridge/default.nix
@@ -17,13 +17,13 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "heisenbridge";
-  version = "1.13.1";
+  version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "hifi";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-sgZql9373xKT7Hi8M5TIZTOkS2AOFoKA1DXYa2f2IkA=";
+    sha256 = "sha256-qp0LVcmWf5lZ52h0V58S6FoIM8RLOd6Y3FRb85j7KRg=";
   };
 
   postPatch = ''
