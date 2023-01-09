From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] .github/labeler.yml: label LXQt pull requests
Date: Mon, 09 Jan 2023 20:57:17 +0000
Message-ID: <209940.patch.8e6809a200b8@nixpkgs.nixlore.dev>
In-Reply-To: <209940@nixpkgs.nixlore.dev>
References: <209940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209940/commits/8e6809a200b8812cc352777563d02cd82ddf9988
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 8d011a4c90a4..44e5dcbf657d 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -73,6 +73,11 @@
 "6.topic: Lumina DE":
   - nixos/modules/services/x11/desktop-managers/lumina.nix
   - pkgs/desktops/lumina/**/*
+
+"6.topic: LXQt":
+  - nixos/modules/services/x11/desktop-managers/lxqt.nix
+  - pkgs/desktops/lxqt/**/*
+
 "6.topic: mate":
   - nixos/modules/services/x11/desktop-managers/mate.nix
   - nixos/tests/mate.nix
