From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] probe-run: 0.1.3 -> 0.1.8
Date: Tue, 08 Sep 2020 23:03:48 +0000
Message-ID: <97481.patch.3505c8bcd093@nixpkgs.nixlore.dev>
In-Reply-To: <97481@nixpkgs.nixlore.dev>
References: <97481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97481/commits/3505c8bcd0932bf3efaba6f64452ce136a07be6f
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/probe-run/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/probe-run/default.nix b/pkgs/development/tools/rust/probe-run/default.nix
index d7adaba36ec1..e331c79499e7 100644
--- a/pkgs/development/tools/rust/probe-run/default.nix
+++ b/pkgs/development/tools/rust/probe-run/default.nix
@@ -2,18 +2,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "probe-run";
-  version = "0.1.3";
+  version = "0.1.8";
 
   src = fetchFromGitHub {
     owner = "knurling-rs";
     repo = "probe-run";
     rev = "v${version}";
-    sha256 = "0r1asnsslzq0mxhnbwzc3fg6j1i1621p11923yp649lqmz598mcx";
+    sha256 = "1jgml8jgnv8a2giblx8jxvfh16y296xm9p6m291i0xcg3fccga70";
   };
 
   nativeBuildInputs = [ pkg-config rustfmt ];
   buildInputs = [ libusb1 ];
-  cargoSha256 = "14rw1q329r9xs28qyy5qhjmw9v8bjab74gdzslky1di6ynkwizd5";
+  cargoSha256 = "14hrvdmrv9ybz2v5pvz6m3ld074l1aiqb2m9y1pch01i1mg347mw";
 
   meta = with stdenv.lib; {
     description = "Custom Cargo runner that transparently runs Rust firmware on a remote device";
