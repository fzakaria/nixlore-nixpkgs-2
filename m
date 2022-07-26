From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_rpm-ostree:_2022.3_=E2=86=92_2022.12?=
Date: Tue, 26 Jul 2022 21:42:40 +0000
Message-ID: <183022.patch.9b5f6d132717@nixpkgs.nixlore.dev>
In-Reply-To: <183022@nixpkgs.nixlore.dev>
References: <183022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183022/commits/9b5f6d13271708e5e655f6614bc6ecd0aa503daa
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/coreos/rpm-ostree/releases/tag/v2022.4
https://github.com/coreos/rpm-ostree/releases/tag/v2022.5
https://github.com/coreos/rpm-ostree/releases/tag/v2022.6
https://github.com/coreos/rpm-ostree/releases/tag/v2022.7
https://github.com/coreos/rpm-ostree/releases/tag/v2022.8
https://github.com/coreos/rpm-ostree/releases/tag/v2022.9
https://github.com/coreos/rpm-ostree/releases/tag/v2022.10
https://github.com/coreos/rpm-ostree/releases/tag/v2022.11
https://github.com/coreos/rpm-ostree/releases/tag/v2022.12
---
 pkgs/tools/misc/rpm-ostree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/rpm-ostree/default.nix b/pkgs/tools/misc/rpm-ostree/default.nix
index e7025217e34d..2e6a050457f7 100644
--- a/pkgs/tools/misc/rpm-ostree/default.nix
+++ b/pkgs/tools/misc/rpm-ostree/default.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rpm-ostree";
-  version = "2022.3";
+  version = "2022.12";
 
   outputs = [ "out" "dev" "man" "devdoc" ];
 
   src = fetchurl {
     url = "https://github.com/coreos/${pname}/releases/download/v${version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-ERDaCLj/qvyzAxmpUfFsCx9fsDjlhQ19PRyUTVZ2Z2w=";
+    sha256 = "sha256-kl9TwrvrIdF/R4NIVXUP2WYDflwB6BE+0j9Rum9jTXY=";
   };
 
   nativeBuildInputs = [
