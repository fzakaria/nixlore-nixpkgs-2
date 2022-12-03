From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CODEOWNERS: Remove piegames from matrix-appservice-irc
Date: Sat, 03 Dec 2022 23:11:37 +0000
Message-ID: <204367.patch.15cf50fda463@nixpkgs.nixlore.dev>
In-Reply-To: <204367@nixpkgs.nixlore.dev>
References: <204367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204367/commits/15cf50fda4632bfc5ba249e88f5be539dec93c36
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e606938c517bf9595c0af2c9fb9ef65fbb6346c5)
---
 .github/CODEOWNERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 696a451e4d0f..8f34ecaa0db3 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -284,11 +284,8 @@
 # Matrix
 /pkgs/servers/heisenbridge                                 @piegamesde
 /pkgs/servers/matrix-conduit                               @piegamesde
-/pkgs/servers/matrix-synapse/matrix-appservice-irc         @piegamesde
 /nixos/modules/services/misc/heisenbridge.nix              @piegamesde
-/nixos/modules/services/misc/matrix-appservice-irc.nix     @piegamesde
 /nixos/modules/services/misc/matrix-conduit.nix            @piegamesde
-/nixos/tests/matrix-appservice-irc.nix                     @piegamesde
 /nixos/tests/matrix-conduit.nix                            @piegamesde
 
 # Dotnet
