From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbpf: fix passthru.tests
Date: Sat, 25 Dec 2021 23:32:58 +0000
Message-ID: <152156.patch.e6b5dd88a715@nixpkgs.nixlore.dev>
In-Reply-To: <152156@nixpkgs.nixlore.dev>
References: <152156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152156/commits/e6b5dd88a715e0afd1d9f8cd0f3f6c8683b87de5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b5158636c84e692ae4d2d1b5db2ffd332db77430
---
 pkgs/os-specific/linux/libbpf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
index 488498d9b570..daee83e61dbc 100644
--- a/pkgs/os-specific/linux/libbpf/default.nix
+++ b/pkgs/os-specific/linux/libbpf/default.nix
@@ -5,6 +5,7 @@
 , stdenv
 , zlib
 , lib
+, nixosTests
 }:
 
 with builtins;
