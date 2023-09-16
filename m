From: "Nadir Ishiguro" <nadir-yttrium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clifm: 1.13 -> 1.14.5
Date: Sat, 16 Sep 2023 16:47:07 +0000
Message-ID: <255503.patch.c488a5aea76b@nixpkgs.nixlore.dev>
In-Reply-To: <255503@nixpkgs.nixlore.dev>
References: <255503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255503/commits/c488a5aea76bc75d3e3f35247bf86c4ccfdae751
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release 1.14.5 on GitHub: https://github.com/leo-arch/clifm/releases/tag/v1.14.5

Release 1.14 on GitHub: https://github.com/leo-arch/clifm/releases/tag/v1.14
---
 pkgs/applications/file-managers/clifm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/file-managers/clifm/default.nix b/pkgs/applications/file-managers/clifm/default.nix
index f07309a8ad80..3841feea8f58 100644
--- a/pkgs/applications/file-managers/clifm/default.nix
+++ b/pkgs/applications/file-managers/clifm/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "clifm";
-  version = "1.13";
+  version = "1.14.5";
 
   src = fetchFromGitHub {
     owner = "leo-arch";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Y9z3HT36Z1fwweOnniRgyNQX1cbrLSGGgB5UAxkq9mI=";
+    sha256 = "sha256-y9jO2lhuZROPEYFge84M978Dql/qNjuqSR7mfkNV4+c=";
   };
 
   buildInputs = [ libcap acl file readline ];
