From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 24 Oct 2021 12:29:09 +0000
Message-ID: <142741.patch.b1087f987423@nixpkgs.nixlore.dev>
In-Reply-To: <142741@nixpkgs.nixlore.dev>
References: <142741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142741/commits/b1087f9874230e834817fd14ca2750c3483e7dba
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/duckstation/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
index 377ea3e62163..eacbc2889019 100644
--- a/pkgs/misc/emulators/duckstation/default.nix
+++ b/pkgs/misc/emulators/duckstation/default.nix
@@ -12,10 +12,10 @@
 , gtk3
 , libevdev
 , curl
-, libpulseaudio ? null
+, libpulseaudio
 , sndio
 , mesa
-, vulkan-loader ? null
+, vulkan-loader
 , wayland
 }:
 mkDerivation rec {
