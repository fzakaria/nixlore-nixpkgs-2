From: "Badi Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex: add badmutex (myself) to maintainers list
Date: Sun, 15 Nov 2020 16:34:08 +0000
Message-ID: <103917.patch.253650f6d0d3@nixpkgs.nixlore.dev>
In-Reply-To: <103917@nixpkgs.nixlore.dev>
References: <103917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103917/commits/253650f6d0d3f7886442292addd93456811db7ad
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/raw.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/plex/raw.nix b/pkgs/servers/plex/raw.nix
index 28cadc221296..925c22091356 100644
--- a/pkgs/servers/plex/raw.nix
+++ b/pkgs/servers/plex/raw.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = platforms.linux;
     maintainers = with maintainers; [
+      badmutex
       colemickens
       forkk
       lnl7
