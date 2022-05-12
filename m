From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/64] treewide: fix additional misspellings and capitalization
Date: Thu, 12 May 2022 06:18:22 +0000
Message-ID: <172663.patch.3c1fe87364d3@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/3c1fe87364d3a8d0dbb916031b8720bc1a477443
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/apache-httpd/vhost-options.nix       | 2 +-
 pkgs/tools/networking/ipv6calc/default.nix                    | 4 ++--
 pkgs/tools/networking/snabb/default.nix                       | 2 +-
 pkgs/tools/networking/tinyfecvpn/default.nix                  | 2 +-
 pkgs/top-level/perl-packages.nix                              | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix b/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
index c52ab2c596e0..867b4c3754e7 100644
--- a/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
@@ -63,7 +63,7 @@ in
 
       description = ''
         Listen addresses for this virtual host.
-        Compared to <literal>listen</literal> this only sets the addreses
+        Compared to <literal>listen</literal> this only sets the addresses
         and the ports are chosen automatically.
       '';
       default = [ "*" ];
diff --git a/pkgs/tools/networking/ipv6calc/default.nix b/pkgs/tools/networking/ipv6calc/default.nix
index 6df96e268eff..a918b68f1c09 100644
--- a/pkgs/tools/networking/ipv6calc/default.nix
+++ b/pkgs/tools/networking/ipv6calc/default.nix
@@ -57,8 +57,8 @@ stdenv.mkDerivation rec {
     description = "Calculate/manipulate (not only) IPv6 addresses";
     longDescription = ''
       ipv6calc is a small utility to manipulate (not only) IPv6 addresses and
-      is able to do other tricky things. Intentions were convering a given
-      IPv6 address into compressed format, convering a given IPv6 address into
+      is able to do other tricky things. Intentions were converting a given
+      IPv6 address into compressed format, converting a given IPv6 address into
       the same format like shown in /proc/net/if_inet6 and (because it was not
       difficult) migrating the Perl program ip6_int into.
       Now only one utiltity is needed to do a lot.
diff --git a/pkgs/tools/networking/snabb/default.nix b/pkgs/tools/networking/snabb/default.nix
index affe6577eb80..5b592476b99c 100644
--- a/pkgs/tools/networking/snabb/default.nix
+++ b/pkgs/tools/networking/snabb/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     longDescription = ''
       Snabb Switch is a LuaJIT-based toolkit for writing high-speed
       packet networking code (such as routing, switching, firewalling,
-      and so on). It includes both a scripting inteface for creating
+      and so on). It includes both a scripting interface for creating
       new applications and also some built-in applications that are
       ready to run.
       It is especially intended for ISPs and other network operators.
diff --git a/pkgs/tools/networking/tinyfecvpn/default.nix b/pkgs/tools/networking/tinyfecvpn/default.nix
index 4587d40a5197..a2e3e5adc958 100644
--- a/pkgs/tools/networking/tinyfecvpn/default.nix
+++ b/pkgs/tools/networking/tinyfecvpn/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://github.com/wangyu-/tinyfecVPN";
-    description = "A VPN Designed for Lossy Links, with Build-in Forward Error Correction(FEC) Support";
+    description = "A VPN designed for lossy links, with built-in forward error correction (FEC) support";
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = with maintainers; [ petabyteboy ];
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f09744e35927..13f70a25feb7 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8907,7 +8907,7 @@ let
       sha256 = "1ixg6kn4h330xfw3xgvqcbzfc3v2wlzjim9803jflhvfhf0rzl16";
     };
     meta = {
-      description = "Perl extension for reading from continously updated files";
+      description = "Perl extension for reading from continuously updated files";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = teams.deshaw.members;
     };
