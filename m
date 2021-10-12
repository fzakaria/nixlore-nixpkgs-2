From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rescuetime: 2.16.5.1 -> 2.16.5.1
Date: Tue, 12 Oct 2021 21:48:16 +0000
Message-ID: <141418.patch.b8343e73fa8f@nixpkgs.nixlore.dev>
In-Reply-To: <141418@nixpkgs.nixlore.dev>
References: <141418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141418/commits/b8343e73fa8f2ac3d9682f27ed65815da211b773
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rescuetime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rescuetime/default.nix b/pkgs/applications/misc/rescuetime/default.nix
index 69f0b26b9ec4..59b2f8183b37 100644
--- a/pkgs/applications/misc/rescuetime/default.nix
+++ b/pkgs/applications/misc/rescuetime/default.nix
@@ -6,11 +6,11 @@ let
     if stdenv.hostPlatform.system == "i686-linux" then fetchurl {
       name = "rescuetime-installer.deb";
       url = "https://www.rescuetime.com/installers/rescuetime_${version}_i386.deb";
-      sha256 = "1xrvyy0higc1fbc8ascpaszvg2bl6x0a35bzmdq6dkay48hnrd8b";
+      sha256 = "C7VsISJezWZwq3+VoUA3dIm3v1aXaYXYcoG9CIH3O/c=";
     } else fetchurl {
       name = "rescuetime-installer.deb";
       url = "https://www.rescuetime.com/installers/rescuetime_${version}_amd64.deb";
-      sha256 = "09ng0yal66d533vzfv27k9l2va03rqbqmsni43qi3hgx7w9wx5ii";
+      sha256 = "MZbOEz/9wRHxINHqihfOA6gtaJpHbPf3GKUZQ5UHzyY=";
     };
 in mkDerivation rec {
   # https://www.rescuetime.com/updates/linux_release_notes.html
