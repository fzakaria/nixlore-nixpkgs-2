From: "Krutonium" <3945538+Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/applications/editors/oni2/default.nix
Date: Sat, 25 Mar 2023 17:28:30 +0000
Message-ID: <223107.patch.6e413c39ede6@nixpkgs.nixlore.dev>
In-Reply-To: <223107@nixpkgs.nixlore.dev>
References: <223107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223107/commits/6e413c39ede64baf51a778331ce0f376b76b54b1
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gardanta Spirito <guardspirit@protonmail.com>
---
 pkgs/applications/editors/oni2/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
index b2f191faa291..8c5d12397ef2 100644
--- a/pkgs/applications/editors/oni2/default.nix
+++ b/pkgs/applications/editors/oni2/default.nix
@@ -4,10 +4,6 @@ let mkOni2 = callPackage ./common.nix { };
 in mkOni2 rec {
   variant = "oni2";
   license = lib.licenses.mit;
-    fullName = "MIT";
-    url = "https://github.com/onivim/oni2/blob/master/LICENSE.md";
-    free = true;
-  };
   version = "0.5.7";
   rev = "v${version}";
   sha256 = "NlN0Ntdwtx5XLjd1ltUzv/bjmJQR5eyRqtmicppP6YU=";
