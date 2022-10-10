From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] guestfs-tools: add optional dependency openssl
Date: Mon, 10 Oct 2022 21:07:27 +0000
Message-ID: <195417.patch.4886f37b9710@nixpkgs.nixlore.dev>
In-Reply-To: <195417@nixpkgs.nixlore.dev>
References: <195417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195417/commits/4886f37b9710c77cb9c988799f7eddbde5afb25e
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/guestfs-tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
index 979dbc6dee86..446d4bcde0b7 100644
--- a/pkgs/tools/virtualization/guestfs-tools/default.nix
+++ b/pkgs/tools/virtualization/guestfs-tools/default.nix
@@ -15,6 +15,7 @@
 , makeWrapper
 , ncurses
 , ocamlPackages
+, openssl
 , pcre2
 , perlPackages
 , pkg-config
@@ -64,6 +65,7 @@ stdenv.mkDerivation rec {
     libvirt
     libxml2
     ncurses
+    openssl
     pcre2
     xz
   ];
