From: "Joseph Lucas" <lucas.jojo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] use mirror:// for fetching
Date: Mon, 04 Oct 2021 12:48:33 +0000
Message-ID: <140477.patch.a0ce935bf124@nixpkgs.nixlore.dev>
In-Reply-To: <140477@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477/commits/a0ce935bf1247375a9332e64a7d138ce00604de4
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/taler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
index 60377ce62d4d..0a116923c972 100644
--- a/pkgs/applications/networking/taler/default.nix
+++ b/pkgs/applications/networking/taler/default.nix
@@ -9,7 +9,7 @@ in rec {
     pname = "taler-exchange";
     version = "0.8.5";
     src = fetchurl {
-      url = "http://ftp.gnu.org/gnu/taler/${pname}-${version}.tar.gz";
+      url = "mirror://gnu/taler/${pname}-${version}.tar.gz";
       sha256 = "sha256-jehQKkDYdDkEXen/LSn0gZi4tYpykYM92W35ZbSLNj4=";
     };
     postPatch = ''
@@ -61,7 +61,7 @@ in rec {
     pname = "taler-merchant";
     version = "0.8.3";
     src = fetchurl {
-      url = "http://ftp.gnu.org/gnu/taler/${pname}-${version}.tar.gz";
+      url = "mirror://gnu/gnu/taler/${pname}-${version}.tar.gz";
       sha256 = "sha256-n7YjJfY8HZevk9o4XbXs6isGFHLmusjCfEb+9maAK0U=";
     };
     postPatch = ''
