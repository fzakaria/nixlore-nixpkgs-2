From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angelfish: fix build
Date: Sun, 23 Apr 2023 17:55:25 +0000
Message-ID: <227847.patch.60c3435ab924@nixpkgs.nixlore.dev>
In-Reply-To: <227847@nixpkgs.nixlore.dev>
References: <227847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227847/commits/60c3435ab9241dad3124a80ba8c8888ec8712b93
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #227824. Sorry!
---
 pkgs/applications/kde/angelfish.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/angelfish.nix b/pkgs/applications/kde/angelfish.nix
index 6de8e703bd70..45cfcad67d8e 100644
--- a/pkgs/applications/kde/angelfish.nix
+++ b/pkgs/applications/kde/angelfish.nix
@@ -20,8 +20,8 @@
 , srcs
 
 # These must be updated in tandem with package updates.
-, cargoShaForVersion ? "23.03.80"
-, cargoSha256 ? "sha256-nXWQNXVlPWRQdDPXR5NsHJR6kaLxV7UxPC0OIubH/4c="
+, cargoShaForVersion ? "23.04.0"
+, cargoSha256 ? "sha256-96Qe8zdLZdOrU/t6J+JJ6V0PXyFOnJF18qDrk4PZGsA="
 }:
 
 # Guard against incomplete updates.
