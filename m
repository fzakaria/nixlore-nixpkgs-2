From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: set meta.mainDarwinApp on Darwin
Date: Sat, 12 Dec 2026 22:44:58 +0000
Message-ID: <601566.patch.0aa847f70693@nixpkgs.nixlore.dev>
In-Reply-To: <601566@nixpkgs.nixlore.dev>
References: <601566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601566/commits/0aa847f706936a08b65c9e9552b77622cda0184c
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/sp/spotify/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spotify/package.nix b/pkgs/by-name/sp/spotify/package.nix
index 7f999fe4b3fa..27d803062528 100644
--- a/pkgs/by-name/sp/spotify/package.nix
+++ b/pkgs/by-name/sp/spotify/package.nix
@@ -22,6 +22,7 @@ let
       "aarch64-darwin"
     ];
     mainProgram = "spotify";
+    mainDarwinApp = "Spotify.app";
   };
 
 in
