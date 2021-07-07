From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] alsa-lib: 1.2.5 -> 1.2.5.1
Date: Wed, 07 Jul 2021 16:44:18 +0000
Message-ID: <129558.patch.fe5fa453274c@nixpkgs.nixlore.dev>
In-Reply-To: <129558@nixpkgs.nixlore.dev>
References: <129558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129558/commits/fe5fa453274c6f0f3f373adcc9afb270ca5a1a7b
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes musl build:

https://git.alsa-project.org/?p=alsa-lib.git;a=commit;h=abe805ed6c7f38e48002e575535afd1f673b9bcd
---
 pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix
index 7d2615824a68..85be4ac58556 100644
--- a/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix
+++ b/pkgs/os-specific/linux/alsa-project/alsa-lib/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "alsa-lib";
-  version = "1.2.5";
+  version = "1.2.5.1";
 
   src = fetchurl {
     url = "mirror://alsa/lib/${pname}-${version}.tar.bz2";
-    sha256 = "067ga0l6zr782kw8jdsqvbb20pcgnl0vkpnnz2n36fq8ii58k4lh";
+    sha256 = "13j367ris25czx8xfjln7hqj6s8a1i99v29zvqsg5jnfa3cj3132";
   };
 
   patches = [
