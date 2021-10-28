From: "Akshat Agarwal" <humancalico@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] tremor-rs: 0.11.2 -> 0.11.5
Date: Thu, 28 Oct 2021 13:37:18 +0000
Message-ID: <143381.patch.b6ffcd17f855@nixpkgs.nixlore.dev>
In-Reply-To: <143381@nixpkgs.nixlore.dev>
References: <143381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143381/commits/b6ffcd17f8550a95c89bd4a42e9c04a4d8485fe9
X-GitHub-Login: ZJvandeWeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 491994686fb797cb94f7a8bec3c5ba9cdb30f4e3)
---
 pkgs/tools/misc/tremor-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
index 9c0a68805a6f..5f6acfd9696f 100644
--- a/pkgs/tools/misc/tremor-rs/default.nix
+++ b/pkgs/tools/misc/tremor-rs/default.nix
@@ -3,16 +3,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tremor";
-  version = "0.11.2";
+  version = "0.11.5";
 
   src = fetchFromGitHub {
     owner = "tremor-rs";
     repo = "tremor-runtime";
     rev = "v${version}";
-    sha256 = "sha256-FedRwFVc+m25+Elj1Vp/fInbK6DVsUpniw29/dtecWo=";
+    sha256 = "sha256-fE0f0tCI2V+HqHZwn9cO+xs0o3o6w0nrJg9Et0zJMOE=";
   };
 
-  cargoSha256 = "sha256-jxXoFOwoBSkn7pv10ctLpD7ko8bokc1ADkB7NQFRC7c=";
+  cargoHash = "sha256-dky9ejzMgKXlzpg+9bmkd7th+EHBpNmZJkgYt2pjuuI=";
 
   nativeBuildInputs = [ cmake pkg-config installShellFiles ];
 
