From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! pipewire, nixos/pipewire: improve documentation
Date: Mon, 26 Apr 2021 15:00:40 +0000
Message-ID: <120748.patch.2e26b48f1cbb@nixpkgs.nixlore.dev>
In-Reply-To: <120748@nixpkgs.nixlore.dev>
References: <120748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120748/commits/2e26b48f1cbb71f2a1719188a0a18130b5183b59
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/pipewire/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/pipewire/README.md b/nixos/modules/services/desktops/pipewire/README.md
index 0f6f9ff09a12..d461b521b1f0 100644
--- a/nixos/modules/services/desktops/pipewire/README.md
+++ b/nixos/modules/services/desktops/pipewire/README.md
@@ -1,6 +1,6 @@
 # Updating
 
 1. Update the version & hash in pkgs/development/libraries/pipewire/default.nix
-2. run `nix build -f /path/to/nixpkgs/checkout pipewire`
+2. run `nix build -f /path/to/nixpkgs/checkout pipewire pipewire.mediaSession`
 3. copy all JSON files from result/nix-support/etc/pipewire and result-mediaSession/nix-support/etc/pipewire/media-session.d to this directory, like this: `cp result/nix-support/etc/pipewire/* result-mediaSession/nix-support/etc/pipewire/media-session.d/* .`
 4. add new files to the module config and passthru tests
