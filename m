From: "Justin Wood" <me@ankhers.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockroachdb-bin: 23.1.7 -> 23.1.8
Date: Mon, 21 Aug 2023 00:56:08 +0000
Message-ID: <250442.patch.5eba65e172de@nixpkgs.nixlore.dev>
In-Reply-To: <250442@nixpkgs.nixlore.dev>
References: <250442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250442/commits/5eba65e172debca3c8c4e57b5f4056d6ec46ca07
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
index 88a5accaffde..da38093a32b1 100644
--- a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
+++ b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "23.1.7";
+  version = "23.1.8";
   name = "cockroachdb";
 
   # For several reasons building cockroach from source has become
@@ -17,11 +17,11 @@ let
   srcs = {
     aarch64-linux = fetchzip {
       url = "https://binaries.cockroachdb.com/cockroach-v${version}.linux-arm64.tgz";
-      hash = "sha256-73qJL3o328NckH6POXv+AUvlAJextb31Vs8NGdc8dwE=";
+      hash = "sha256-Uma7iLDZ9WsVEGo3eWAVsxUFfedLssVkkhe9u1S0EgQ=";
     };
     x86_64-linux = fetchzip {
       url = "https://binaries.cockroachdb.com/cockroach-v${version}.linux-amd64.tgz";
-      hash = "sha256-FL/zDrl+QstBp54LE9/SbIfSPorneGZSef6dcOQJbSo=";
+      hash = "sha256-Cg3EIvU+vxByjlMj8TYmj0z85DRoxOJjDsw7zi3+3mA=";
     };
   };
   src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
