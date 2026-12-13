From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphest: run checkPhase
Date: Sun, 13 Dec 2026 12:04:41 +0000
Message-ID: <601816.patch.f106898ea015@nixpkgs.nixlore.dev>
In-Reply-To: <601816@nixpkgs.nixlore.dev>
References: <601816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601816/commits/f106898ea0157173ae3d0d15cb6da876ec4ff802
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I0a69de8d8dee96a0a36ea886afcba1cb6a6a6964
---
 pkgs/by-name/gr/graphest/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
index 8544769d0086..6d8d79b0a402 100644
--- a/pkgs/by-name/gr/graphest/package.nix
+++ b/pkgs/by-name/gr/graphest/package.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
   yarnBuildScript = "build:app";
 
+  doCheck = true;
+
   checkPhase = ''
     runHook preCheck
 
