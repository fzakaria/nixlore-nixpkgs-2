From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phosh: migrate to gitlab.gnome.org
Date: Wed, 11 Aug 2021 23:53:44 +0000
Message-ID: <133562.patch.43d54d7a9e8d@nixpkgs.nixlore.dev>
In-Reply-To: <133562@nixpkgs.nixlore.dev>
References: <133562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133562/commits/43d54d7a9e8dbd3978a26761ad4ef6a84857c89d
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://source.puri.sm/Librem5/phosh :

> As of 2021-08-02 Upstream development moved to GNOME's gitlab. The new location for code and issues is at https://gitlab.gnome.org/World/Phosh/phosh.
---
 pkgs/applications/window-managers/phosh/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 985814a0a132..07b90c6f7216 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -40,8 +40,9 @@ in stdenv.mkDerivation rec {
   version = "0.12.1";
 
   src = fetchFromGitLab {
-    domain = "source.puri.sm";
-    owner = "Librem5";
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "Phosh";
     repo = pname;
     rev = "v${version}";
     sha256 = "048g5sp9jgfiwq6n8my4msm7wy3pdhbg0wxqxvps4m8qf8wa7ffq";
