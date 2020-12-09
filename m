From: "Maxine E. Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nomad_0_12: 0.12.5 -> 0.12.6
Date: Wed, 09 Dec 2020 04:37:37 +0000
Message-ID: <106416.patch.bedf9d11ee3d@nixpkgs.nixlore.dev>
In-Reply-To: <106416@nixpkgs.nixlore.dev>
References: <106416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106416/commits/bedf9d11ee3dc5109e0bae11a05d0c03cd8e0b95
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed6f7108df0d37cd14bf5523ceb796c18511ed9a)
---
 pkgs/applications/networking/cluster/nomad/0.12.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nomad/0.12.nix b/pkgs/applications/networking/cluster/nomad/0.12.nix
index 987ecaac157b..b92bf568b79f 100644
--- a/pkgs/applications/networking/cluster/nomad/0.12.nix
+++ b/pkgs/applications/networking/cluster/nomad/0.12.nix
@@ -2,6 +2,6 @@
 
 callPackage ./generic.nix {
   inherit buildGoPackage;
-  version = "0.12.5";
-  sha256 = "15cadw8rwdi7iphki8hg3jvxfh0cbxn4i0b1mds1j8z0s7j75mci";
+  version = "0.12.6";
+  sha256 = "1fd7i50zc7g7d879bijh1ckvyq0h28169p6hw5ip71n71zhvvgp0";
 }
