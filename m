From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] specr-transpile: 0.1.21 -> 0.1.22
Date: Thu, 24 Aug 2023 01:14:29 +0000
Message-ID: <251068.patch.50b3adf58255@nixpkgs.nixlore.dev>
In-Reply-To: <251068@nixpkgs.nixlore.dev>
References: <251068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251068/commits/50b3adf58255d3a893bccb422502e7c14b42462e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://diff.rs/specr-transpile/0.1.21/0.1.22
---
 pkgs/development/tools/rust/specr-transpile/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/specr-transpile/default.nix b/pkgs/development/tools/rust/specr-transpile/default.nix
index b41e18f565ba1..e5290700c3104 100644
--- a/pkgs/development/tools/rust/specr-transpile/default.nix
+++ b/pkgs/development/tools/rust/specr-transpile/default.nix
@@ -5,14 +5,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "specr-transpile";
-  version = "0.1.21";
+  version = "0.1.22";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-tFiCE6UJ7Jl/KJ7efwcHrX511Rs14ck4a7eY4dpusUc=";
+    hash = "sha256-D3UdQ3L7fSSFWlVSjqjEUqNCQebMHOtZnJqO7sBjm14=";
   };
 
-  cargoHash = "sha256-zBo1tLyfNSt04TuYP/SYmqC0ov9HmuXF013EqvrvY20=";
+  cargoHash = "sha256-f0Gwxr7J56Q11Rv26mycCYbCidr5bXUwo4kmnVWMCz4=";
 
   meta = with lib; {
     description = "Converts Specr lang code to Rust";
