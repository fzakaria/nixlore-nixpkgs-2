From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/nginx-proxyprotocol: add raitobezarius as a maintainer
Date: Fri, 21 Jul 2023 19:13:57 +0000
Message-ID: <244702.patch.72cfcbebd6a1@nixpkgs.nixlore.dev>
In-Reply-To: <244702@nixpkgs.nixlore.dev>
References: <244702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244702/commits/72cfcbebd6a1951e2aa09b9807d7a5b3655cb9bc
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added this feature, I will maintain it.
---
 nixos/tests/nginx-proxyprotocol/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/nginx-proxyprotocol/default.nix b/nixos/tests/nginx-proxyprotocol/default.nix
index 9ef5d01cd65b..2ff7debfcbe2 100644
--- a/nixos/tests/nginx-proxyprotocol/default.nix
+++ b/nixos/tests/nginx-proxyprotocol/default.nix
@@ -4,6 +4,10 @@ in
 import ../make-test-python.nix ({ pkgs, ... }: {
   name = "nginx-proxyprotocol";
 
+  meta = {
+    maintainers = with pkgs.lib.maintainers; [ raitobezarius ];
+  };
+
   nodes = {
     webserver = { pkgs, lib, ... }: {
       environment.systemPackages = [ pkgs.netcat ];
