From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] temurin-bin/generate-sources.py: add ppc64le to rosetta stone
Date: Wed, 04 Jan 2023 21:08:47 +0000
Message-ID: <209089.patch.7361d240a814@nixpkgs.nixlore.dev>
In-Reply-To: <209089@nixpkgs.nixlore.dev>
References: <209089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209089/commits/7361d240a814a59e70d6726db17616297d1d7a6e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/temurin-bin/generate-sources.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/temurin-bin/generate-sources.py b/pkgs/development/compilers/temurin-bin/generate-sources.py
index f963c6791d0f..3e043275a7d9 100755
--- a/pkgs/development/compilers/temurin-bin/generate-sources.py
+++ b/pkgs/development/compilers/temurin-bin/generate-sources.py
@@ -15,6 +15,7 @@ arch_to_nixos = {
     "x64": ("x86_64",),
     "aarch64": ("aarch64",),
     "arm": ("armv6l", "armv7l"),
+    "ppc64le": ("powerpc64le",),
 }
 
 def generate_sources(assets, feature_version, out):
