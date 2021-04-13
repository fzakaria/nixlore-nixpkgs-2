From: "Stephane TEYSSIER" <stephane.teyssier@wescale.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] terraform-providers.keycloak: 1.20.0 -> 3.0.0
Date: Tue, 13 Apr 2021 10:12:52 +0000
Message-ID: <119314.patch.317188f03f7a@nixpkgs.nixlore.dev>
In-Reply-To: <119314@nixpkgs.nixlore.dev>
References: <119314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119314/commits/317188f03f7a6700f23d384731e202d546083e27
X-GitHub-Login: yesteph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-providers/keycloak/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/keycloak/default.nix b/pkgs/applications/networking/cluster/terraform-providers/keycloak/default.nix
index 043e081d94ed..c687733af128 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/keycloak/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/keycloak/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "terraform-provider-keycloak";
-  version = "1.20.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "mrparkers";
     repo = "terraform-provider-keycloak";
     rev = version;
-    sha256 = "1h8780k8345pf0s14k1pmwdjbv2j08h4rq3jwds81mmv6qgj1r2n";
+    sha256 = "1q9vzmj9c7mznv6al58d3rs5kk1fh28k1qccx46hcbk82z52da3a";
   };
 
-  vendorSha256 = "12iary7p5qsbl4xdhfd1wh92mvf2fiylnb3m1d3m7cdcn32rfimq";
+  vendorSha256 = "0kh6lljvqd577s19gx0fmfsmx9wm3ikla3jz16lbwwb8ahbqcw1f";
 
   doCheck = false;
 
