From: "branwright1" <ignacy423@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river: unstable 2021-04-08 -> unstable 2021-04-27
Date: Thu, 29 Apr 2021 20:16:09 +0000
Message-ID: <121200.patch.d8b056439e8b@nixpkgs.nixlore.dev>
In-Reply-To: <121200@nixpkgs.nixlore.dev>
References: <121200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121200/commits/d8b056439e8b2ef91cd1900dc5c135b222cf256a
X-GitHub-Login: heavyrain266
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/river/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index 5c20bd17fc72..9b40d34b6f24 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "river";
-  version = "unstable-2021-04-08";
+  version = "unstable-2021-04-27";
 
   src = fetchFromGitHub {
     owner = "ifreund";
-    repo = "river";
-    rev = "9e3e92050e04320949c6cd995273c30319ebd515";
-    sha256 = "1v8dpbadsb3c7bc84sai09dbqv5s5s5d77vs12kdkd45x0ppmk3j";
+    repo = pname;
+    rev = "0c8e718d95a6a621b9cba0caa9158915e567b076";
+    sha256 = "1jjh0dzxi7hy4mg8vag6ipfwb9qxm5lfc07njp1mx6m81nq76ybk";
     fetchSubmodules = true;
   };
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   '';
   installPhase = ''
     zig build -Drelease-safe -Dxwayland -Dman-pages --prefix $out install
-   '';
+  '';
 
   nativeBuildInputs = [ zig wayland scdoc pkg-config ];
 
