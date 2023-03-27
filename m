From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/interpreters/octave/wrap-octave.nix
Date: Mon, 27 Mar 2023 18:57:13 +0000
Message-ID: <223429.patch.46534c43b576@nixpkgs.nixlore.dev>
In-Reply-To: <223429@nixpkgs.nixlore.dev>
References: <223429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223429/commits/46534c43b576dee55ebbe83c2d38afb6de696bd7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/octave/wrap-octave.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/octave/wrap-octave.nix b/pkgs/development/interpreters/octave/wrap-octave.nix
index 18a532226efe..1959ba6c4925 100644
--- a/pkgs/development/interpreters/octave/wrap-octave.nix
+++ b/pkgs/development/interpreters/octave/wrap-octave.nix
@@ -1,4 +1,5 @@
-{ octave
+{ lib
+, octave
 , makeSetupHook
 , makeWrapper
 }:
