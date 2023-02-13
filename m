From: "Slin Lee" <slin@slinlee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vhs: remove unneeded buildInputs
Date: Mon, 13 Feb 2023 20:50:57 +0000
Message-ID: <216224.patch.e9748e4b9bc3@nixpkgs.nixlore.dev>
In-Reply-To: <216224@nixpkgs.nixlore.dev>
References: <216224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216224/commits/e9748e4b9bc39bd5efca90f5eb5f098741276dd4
X-GitHub-Login: slinlee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vhs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/vhs/default.nix b/pkgs/applications/misc/vhs/default.nix
index fc66c908be70..ee24812881e2 100644
--- a/pkgs/applications/misc/vhs/default.nix
+++ b/pkgs/applications/misc/vhs/default.nix
@@ -14,7 +14,6 @@ buildGoModule rec {
   vendorHash = "sha256-9nkRr5Jh1nbI+XXbPj9KB0ZbLybv5JUVovpB311fO38=";
 
   nativeBuildInputs = [ installShellFiles makeWrapper ];
-  buildInputs = [ ttyd ffmpeg ];
 
   ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
 
