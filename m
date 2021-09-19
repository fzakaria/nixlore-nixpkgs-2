From: "Dmitry Bogatov" <kaction@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/driftctl/default.nix
Date: Sun, 19 Sep 2021 05:24:49 +0000
Message-ID: <138494.patch.3f2049618a91@nixpkgs.nixlore.dev>
In-Reply-To: <138494@nixpkgs.nixlore.dev>
References: <138494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138494/commits/3f2049618a917b08f901c901c5d92052086fe136
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/cluster/driftctl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/driftctl/default.nix b/pkgs/applications/networking/cluster/driftctl/default.nix
index 8ec64cbff6f6..c42fb87d8079 100644
--- a/pkgs/applications/networking/cluster/driftctl/default.nix
+++ b/pkgs/applications/networking/cluster/driftctl/default.nix
@@ -10,6 +10,7 @@ buildGoModule rec {
     rev = "v${version}";
     sha256 = "sha256-rWC4jqquVWJmHV/dnH+DsxlNiAY01xnq9z0/owS4Yis=";
   };
+
   vendorSha256 = "sha256-d8vASP8KnUeUkaHRU8kCE7FCt2QLGu5ET5BN3GM2O9c=";
 
   postUnpack = ''
