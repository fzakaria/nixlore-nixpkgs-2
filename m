From: "mwdomino" <mdominey@equinix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix typo
Date: Thu, 14 Apr 2022 18:09:16 +0000
Message-ID: <168669.patch.44182f2e859a@nixpkgs.nixlore.dev>
In-Reply-To: <168669@nixpkgs.nixlore.dev>
References: <168669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168669/commits/44182f2e859a66ae47426f40c97757d27b5b440d
X-GitHub-Login: mwdomino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2cab1be0fd5..27fbf6f561ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35010,3 +35010,4 @@ with pkgs;
   honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
 
   bloomrpc = callPackage ../tools/networking/bloomrpc { };
+}
