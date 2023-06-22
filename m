From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.os-prober: add missing kbd extra dep
Date: Thu, 22 Jun 2023 19:14:54 +0000
Message-ID: <239243.patch.804da1417535@nixpkgs.nixlore.dev>
In-Reply-To: <239243@nixpkgs.nixlore.dev>
References: <239243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239243/commits/804da1417535b60c040bf7938ae6f357a9991b25
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d48e365ff604796ecfd970bc6bc3a7546d8b0a12)
---
 nixos/tests/os-prober.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index 0f7b723d5b3b..22e720824c80 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -83,6 +83,8 @@ in {
           docbook5
           docbook_xsl_ns
           grub2
+          kbd
+          kbd.dev
           kmod.dev
           libarchive
           libarchive.dev
