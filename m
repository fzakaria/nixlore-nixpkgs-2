From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] headscale: 0.16.4 -> 0.17.0
Date: Fri, 02 Dec 2022 22:42:14 +0000
Message-ID: <204191.patch.bc867647060d@nixpkgs.nixlore.dev>
In-Reply-To: <204191@nixpkgs.nixlore.dev>
References: <204191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204191/commits/bc867647060de0a11ac76d91d63576672614722a
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/headscale/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
index 34455918c2ff..32ef2c3e299c 100644
--- a/pkgs/servers/headscale/default.nix
+++ b/pkgs/servers/headscale/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "headscale";
-  version = "0.16.4";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "juanfont";
