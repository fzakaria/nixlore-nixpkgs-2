From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fizz: 2023.02.06.00 -> 2023.02.13.00
Date: Wed, 22 Feb 2023 06:41:18 +0000
Message-ID: <217633.patch.49e3db1c608a@nixpkgs.nixlore.dev>
In-Reply-To: <217633@nixpkgs.nixlore.dev>
References: <217633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217633/commits/49e3db1c608a8d29c10dd856771c3a36e6e42488
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fizz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fizz/default.nix b/pkgs/development/libraries/fizz/default.nix
index f00980cdd9be..5733fd2b275d 100644
--- a/pkgs/development/libraries/fizz/default.nix
+++ b/pkgs/development/libraries/fizz/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fizz";
-  version = "2023.02.06.00";
+  version = "2023.02.13.00";
 
   src = fetchFromGitHub {
     owner = "facebookincubator";
     repo = "fizz";
     rev = "v${version}";
-    sha256 = "sha256-JwRoIiSumT1jw5/VX/TkxpTJbrmLLke27xH8UHtrs2c=";
+    sha256 = "sha256-E7gyj+Yt4NINDJ3sYZ78Rq5PJVf/NiAmo+NpuFc3kH8=";
   };
 
   nativeBuildInputs = [ cmake ];
