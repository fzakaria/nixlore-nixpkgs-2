From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] Add libnuma to library path
Date: Sat, 26 Jun 2021 23:34:02 +0000
Message-ID: <128262.patch.5a439384e5c2@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/5a439384e5c27e3a7e3e0825df2abc817ac60c98
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/aws-client-vpn/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index 71ac4e4cae56..c90ef73ec35d 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -8,6 +8,7 @@
 , kerberos
 , libredirect
 , lttng-ust
+, numactl
 , wrapGAppsHook
 , zlib
 }:
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
         icu
         kerberos
         lttng-ust
+        numactl
         stdenv.cc.cc.lib
         zlib
       ]; in
