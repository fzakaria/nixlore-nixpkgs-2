From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/release notes: correction
Date: Thu, 08 Oct 2020 22:24:49 +0000
Message-ID: <100057.patch.b4032404b876@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057/commits/b4032404b8767e7bf19ac3e4c73309fea56f1763
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2111.section.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 478535e2e455..e597aac119f9 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -18,11 +18,10 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - Activation scripts can now opt int to be run when running `nixos-rebuild dry-activate` and detect the dry activation by reading `$NIXOS_ACTION`.
   This allows activation scripts to output what they would change if the activation was really run.
+  The users/modules activation script supports this and outputs some of is actions.
 
 - KDE Plasma now finally works on Wayland.
 
-  The users/modules activation script supports this and outputs some of is actions.
-
 - bash now defaults to major version 5.
 
 - Systemd was updated to version 249 (from 247).
