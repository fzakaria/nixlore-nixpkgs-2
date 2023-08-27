From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] remnote: add icon
Date: Sun, 27 Aug 2023 13:20:37 +0000
Message-ID: <251774.patch.26fc901e6c60@nixpkgs.nixlore.dev>
In-Reply-To: <251774@nixpkgs.nixlore.dev>
References: <251774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251774/commits/26fc901e6c60378a47c3503d5694aa7126157309
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index c00189d257883..86f9e89a6fdcb 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -10,6 +10,10 @@ stdenv.mkDerivation rec {
   appexec = appimageTools.wrapType2 {
     inherit pname version src;
   };
+  icon = fetchurl {
+    url = "https://www.remnote.io/icon.png";
+    sha256 = "sha256-r5D7fNefKPdjtmV7f/88Gn3tqeEG8LGuD4nHI/sCk94=";
+  };
 
   meta = with lib; {
     description = "A note-taking application focused on learning and productivity";
