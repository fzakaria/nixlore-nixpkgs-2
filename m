From: "Jacob Alexander Tice" <jacob.a.tice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] actually 1.30.1?
Date: Sat, 06 May 2023 14:22:36 +0000
Message-ID: <230345.patch.9c66c74ea128@nixpkgs.nixlore.dev>
In-Reply-To: <230345@nixpkgs.nixlore.dev>
References: <230345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230345/commits/9c66c74ea128a042157427be9c5b428cfec2d9aa
X-GitHub-Login: daemonspudguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/vulkan.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index da30061f4135..240405067807 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -7,11 +7,11 @@ stdenv.mkDerivation rec {
   version = "1.30.1";
 
   src = fetchFromGitHub {
-    owner = "Novum";
-    repo = "vkQuake";
-    rev = version;
-    sha256 = "sha256-+8DU1QT3Lgqf1AIReVnXQ2Lq6R6eBb8VjdkJfAn/Rtc=";
-  };
+    "owner": "Novum",
+    "repo": "vkQuake",
+    "rev": "6bc47356258cc901b2643a1bf4e47a12199a869a",
+    "sha256": "l+Qhwhc7rFjrWSBGDFdIup+Pbk3nRYBR/YZCk4UiKI0="
+};
 
   sourceRoot = "source/Quake";
 
