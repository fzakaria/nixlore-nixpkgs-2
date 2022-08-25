From: "Iztok Fister Jr" <iztok@iztok-jr-fister.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update pkgs/applications/science/machine-learning/uarmsolver/default.nix
Date: Thu, 25 Aug 2022 09:03:32 +0000
Message-ID: <188274.patch.a85d078118df@nixpkgs.nixlore.dev>
In-Reply-To: <188274@nixpkgs.nixlore.dev>
References: <188274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188274/commits/a85d078118dfd9fdc2684500e90aea40e4e18682
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../science/machine-learning/uarmsolver/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/machine-learning/uarmsolver/default.nix b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
index 45ce35e6d829..aeccc8a5e6e7 100644
--- a/pkgs/applications/science/machine-learning/uarmsolver/default.nix
+++ b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
    owner = "firefly-cpp";
    repo = "uARMSolver";
-   rev = "${version}";
+   rev = version;
    sha256 = "17px69z0kw0z6cip41c45i6srbw56b0md92i9vbqyzinx8b75mzw";
   };
 
