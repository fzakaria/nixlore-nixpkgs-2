From: "neirenoir" <blacktaypngs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bumped ledger-live-desktop version to 2.37.1
Date: Sun, 23 Jan 2022 03:25:08 +0000
Message-ID: <156257.patch.6ccb43bc6764@nixpkgs.nixlore.dev>
In-Reply-To: <156257@nixpkgs.nixlore.dev>
References: <156257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156257/commits/6ccb43bc6764ce9626b864a9bbe41d15bb8919d3
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/ledger-live-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
index 908ace89db55..0263c8569219 100644
--- a/pkgs/applications/blockchains/ledger-live-desktop/default.nix
+++ b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
@@ -2,12 +2,12 @@
 
 let
   pname = "ledger-live-desktop";
-  version = "2.36.3";
+  version = "2.37.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/LedgerHQ/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "sha256:1sxsr70nm86fyx2m3wf694x1p6kvmkwxw6fqnslpbyjpyi9x73cd";
+    hash = "sha256:4a36a06d926e93ba0f29c7693ad4c76c78241e1d2d1fb582c365e94ffd8e896a";
   };
 
   appimageContents = appimageTools.extractType2 {
