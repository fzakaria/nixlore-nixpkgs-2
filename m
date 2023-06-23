From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/60] nixosTests.os-prober: add missing kbd extra dep
Date: Fri, 23 Jun 2023 03:16:05 +0000
Message-ID: <239281.patch.be157b353898@nixpkgs.nixlore.dev>
In-Reply-To: <239281@nixpkgs.nixlore.dev>
References: <239281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239281/commits/be157b353898c92a2009531e8a36516978e167a1
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
