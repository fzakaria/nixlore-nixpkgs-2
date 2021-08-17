From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/traefik-certs-dumper/default.nix
Date: Tue, 17 Aug 2021 11:38:49 +0000
Message-ID: <134428.patch.27638abf0a4a@nixpkgs.nixlore.dev>
In-Reply-To: <134428@nixpkgs.nixlore.dev>
References: <134428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134428/commits/27638abf0a4a894a6d8bd0c2574f88c400803b70
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/traefik-certs-dumper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/traefik-certs-dumper/default.nix b/pkgs/tools/misc/traefik-certs-dumper/default.nix
index 9eb460ad865c..fc0062185b23 100644
--- a/pkgs/tools/misc/traefik-certs-dumper/default.nix
+++ b/pkgs/tools/misc/traefik-certs-dumper/default.nix
@@ -1,4 +1,5 @@
 { fetchFromGitHub, buildGoModule, lib }:
+
 buildGoModule rec {
   pname = "traefik-certs-dumper";
   version = "2.7.4";
