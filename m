From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospike: mark as insecure
Date: Thu, 23 Mar 2023 08:22:57 +0000
Message-ID: <222686.patch.ae0f402b4c60@nixpkgs.nixlore.dev>
In-Reply-To: <222686@nixpkgs.nixlore.dev>
References: <222686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222686/commits/ae0f402b4c60af3f0130d80ff70d400e02f761a2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/aerospike/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nosql/aerospike/default.nix b/pkgs/servers/nosql/aerospike/default.nix
index f35b1285da40..9c0d034d7b3a 100644
--- a/pkgs/servers/nosql/aerospike/default.nix
+++ b/pkgs/servers/nosql/aerospike/default.nix
@@ -35,5 +35,6 @@ stdenv.mkDerivation rec {
     license = licenses.agpl3;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ kalbasit ];
+    knownVulnerabilities = [ "CVE-2020-13151" ];
   };
 }
