From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: set meta.mainDarwinApp on Darwin
Date: Sat, 12 Dec 2026 22:44:58 +0000
Message-ID: <601566.patch.09657e8da830@nixpkgs.nixlore.dev>
In-Reply-To: <601566@nixpkgs.nixlore.dev>
References: <601566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601566/commits/09657e8da830ffa08ca029939686db4fad138b48
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/sp/spotify/darwin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index 232908720a79..a07fa3ba25e5 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation {
   passthru = { inherit updateScript; };
 
   meta = meta // {
+    mainDarwinApp = "Spotify.app";
     maintainers = with lib.maintainers; [
       matteopacini
       Enzime
