From: "Richard Scharf" <72913455+RichardScharf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ran nixfmt
Date: Sat, 12 Dec 2026 19:03:25 +0000
Message-ID: <601481.patch.7546c78e0577@nixpkgs.nixlore.dev>
In-Reply-To: <601481@nixpkgs.nixlore.dev>
References: <601481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601481/commits/7546c78e057719fc45dadbd50418f19a5ac74fc9
X-GitHub-Login: RichardScharf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/madness-interactive-reloaded/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/madness-interactive-reloaded/package.nix b/pkgs/by-name/ma/madness-interactive-reloaded/package.nix
index f2790e9f48b4..99aea6eda8cc 100644
--- a/pkgs/by-name/ma/madness-interactive-reloaded/package.nix
+++ b/pkgs/by-name/ma/madness-interactive-reloaded/package.nix
@@ -86,7 +86,7 @@ buildDotnetModule rec {
     })
   ];
 
-# Upstream PR #426 adds SkiaSharp.NativeAssets.Linux 3.116.1 while Walgelijk 0.30.0 uses
+  # Upstream PR #426 adds SkiaSharp.NativeAssets.Linux 3.116.1 while Walgelijk 0.30.0 uses
   # SkiaSharp 2.88.9, causing SkiaSharp.SKData to fail initialization (ABI 116 vs 88).
   # Pin the Linux native assets to 2.88.9 to match the managed assembly.
   postPatch = ''
