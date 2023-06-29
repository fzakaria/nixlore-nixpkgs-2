From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in 23.05 release notes
Date: Thu, 29 Jun 2023 06:08:34 +0000
Message-ID: <240471.patch.a42c097d409f@nixpkgs.nixlore.dev>
In-Reply-To: <240471@nixpkgs.nixlore.dev>
References: <240471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240471/commits/a42c097d409f349e3bfa693ff868420052d839a6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f206d2bdd0410bb2210de3a2419049a66f9c716)
---
 nixos/doc/manual/release-notes/rl-2305.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index ca658ad9a592..cd524e840d42 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -189,7 +189,7 @@ In addition to numerous new and updated packages, this release has the following
     "hmac-sha2-512"
     "hmac-sha2-256"
     "umac-128@openssh.com"
-  };
+  ];
   ```
 
 - `podman` now uses the `netavark` network stack. Users will need to delete all of their local containers, images, volumes, etc, by running `podman system reset --force` once before upgrading their systems.
