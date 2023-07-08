From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: Add module system label
Date: Sat, 08 Jul 2023 19:01:12 +0000
Message-ID: <242323.patch.6975e32fc40f@nixpkgs.nixlore.dev>
In-Reply-To: <242323@nixpkgs.nixlore.dev>
References: <242323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242323/commits/6975e32fc40f0a44dbc337795cf0ff69a0780899
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 6a60f23cfcd6..283a928f9674 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -83,6 +83,13 @@
   - nixos/tests/mate.nix
   - pkgs/desktops/mate/**/*
 
+"6.topic: module system":
+  - lib/modules.nix
+  - lib/types.nix
+  - lib/options.nix
+  - lib/tests/modules.sh
+  - lib/tests/modules/**
+
 "6.topic: nixos":
   - nixos/**/*
   - pkgs/os-specific/linux/nixos-rebuild/**/*
