From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poppler: 20.08.0 -> 20.12.1
Date: Wed, 04 Nov 2020 07:13:53 +0000
Message-ID: <102723.patch.8ca03822ca17@nixpkgs.nixlore.dev>
In-Reply-To: <102723@nixpkgs.nixlore.dev>
References: <102723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102723/commits/8ca03822ca17cae8a3293cd6319e5747a439d448
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- 20.09.0: https://lists.freedesktop.org/archives/poppler/2020-September/014432.html
- 20.10.0: https://lists.freedesktop.org/archives/poppler/2020-October/014467.html
- 20.11.0: https://lists.freedesktop.org/archives/poppler/2020-November/014499.html
- 20.12.0: https://lists.freedesktop.org/archives/poppler/2020-December/014546.html
- 20.12.1: https://lists.freedesktop.org/archives/poppler/2020-December/014562.html
---
 pkgs/development/libraries/poppler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 074868251d0a..e7b9a26f19fd 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -12,11 +12,11 @@ let
 in
 stdenv.mkDerivation rec {
   name = "poppler-${suffix}-${version}";
-  version = "20.08.0"; # beware: updates often break cups-filters build, check texlive and scribusUnstable too!
+  version = "20.12.1"; # beware: updates often break cups-filters build, check texlive and scribusUnstable too!
 
   src = fetchurl {
     url = "${meta.homepage}/poppler-${version}.tar.xz";
-    sha256 = "19gchq6fpa00ic5rn1zmjzxx85cif4hbdrsjcfd2aqxz9gqgwrdf";
+    sha256 = "0dbv1y9i5ahg6namz6gw2d0njnmrigr4a80dbxvnqad4q232banh";
   };
 
   outputs = [ "out" "dev" ];
