From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: 9.18.1 -> 9.18.2
Date: Fri, 22 Apr 2022 11:56:02 +0000
Message-ID: <169770.patch.c575d125127c@nixpkgs.nixlore.dev>
In-Reply-To: <169770@nixpkgs.nixlore.dev>
References: <169770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169770/commits/c575d125127c4a59e163fe4286d6f140586f3c81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/bind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index 435e3ae45fbc..7095fc87d66d 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bind";
-  version = "9.18.1";
+  version = "9.18.2";
 
   src = fetchurl {
     url = "https://downloads.isc.org/isc/bind9/${version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-V8ev2HFpTWFctN77HBvW7QIzUJQ9dFhBTbjUk+9WBCc=";
+    sha256 = "sha256-Lks4d5u6CiPuY0/ffFJf2XlMQdaSv9g82iWCOio+2Wk=";
   };
 
   outputs = [ "out" "lib" "dev" "man" "dnsutils" "host" ];
