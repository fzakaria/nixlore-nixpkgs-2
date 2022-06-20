From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/41] vendor libffi
Date: Mon, 20 Jun 2022 12:25:44 +0000
Message-ID: <178320.patch.67bc89b2086c@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/67bc89b2086c2cc33a81f0a648ca8220469ba09e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/vendored.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/koreader/vendored.nix b/pkgs/applications/misc/koreader/vendored.nix
index eaf94356e1eb..b478b0c3b474 100644
--- a/pkgs/applications/misc/koreader/vendored.nix
+++ b/pkgs/applications/misc/koreader/vendored.nix
@@ -31,6 +31,11 @@
     hash = "sha256-x30NoxAq7JwH9DZx5gYR6/+JqZbvFZSXzo5Z0HV4axI=";
     filename = "gettext-0.21.tar.gz";
   };
+  libffi = {
+    url = "https://sourceware.org/pub/libffi/libffi-3.3.tar.gz";
+    hash = "sha256-cvunkicD3fp6Ao1ROsFahcjVTI1n9V+lpIAohdxlIFY=";
+    filename = "libffi-3.3.tar.gz";
+  };
 
   # vendored git repos
   curl = {
