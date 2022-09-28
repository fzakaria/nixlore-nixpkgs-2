From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vault: 1.10.5 -> 1.10.6
Date: Wed, 28 Sep 2022 19:43:12 +0000
Message-ID: <193385.patch.7727032cf133@nixpkgs.nixlore.dev>
In-Reply-To: <193385@nixpkgs.nixlore.dev>
References: <193385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193385/commits/7727032cf133e3ed1c7b1901d5581894bff272a4
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vault/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index a682b9cbb5bb..264e8189e52e 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "vault";
-  version = "1.10.5";
+  version = "1.10.6";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
     rev = "v${version}";
-    sha256 = "sha256-c9E+5WviguvZFPryWuXjcocgZdZsithZPmZ1iIC3Gck=";
+    sha256 = "sha256-YCLhQxT1yIScYulJectv5bNkGOB8I7cKMAneay6iWcc=";
   };
 
-  vendorSha256 = "sha256-AKh7MICGhzZsyeJ8uj/F2lx/G1nh8e3Q6ZXzHtZ+P38=";
+  vendorSha256 = "sha256-7IdzOEJsT3tD/4L5bg1CQGVCHkXgzvlxLVnSOACkRzQ=";
 
   subPackages = [ "." ];
 
