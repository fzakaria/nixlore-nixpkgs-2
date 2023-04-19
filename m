From: "Camille M" <camillemondon@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/office/zotero-dev/default.nix
Date: Wed, 19 Apr 2023 12:11:52 +0000
Message-ID: <227053.patch.c24bbe60c6f7@nixpkgs.nixlore.dev>
In-Reply-To: <227053@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053/commits/c24bbe60c6f7fde7c005f34ed1c159a17acabded
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/office/zotero-dev/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/zotero-dev/default.nix b/pkgs/applications/office/zotero-dev/default.nix
index f886535fe676..71d352e9b657 100644
--- a/pkgs/applications/office/zotero-dev/default.nix
+++ b/pkgs/applications/office/zotero-dev/default.nix
@@ -316,7 +316,7 @@ let
       sed -i xpi/build_xpi -Ee "/-aL/a '--chmod=Du=rwx',"
     '';
 
-    buildInputs = [ python3 rsync perl ];
+    nativeBuildInputs = [ python3 rsync perl ];
 
     buildPhase = ''
       python3 xpi/build_xpi -s ${zotero-client}/build -c source -m ${rev}
