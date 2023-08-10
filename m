From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] netdata-go-plugins: add raitobezarius as a maintainer
Date: Thu, 10 Aug 2023 16:47:25 +0000
Message-ID: <248382.patch.ffba3f19b5d8@nixpkgs.nixlore.dev>
In-Reply-To: <248382@nixpkgs.nixlore.dev>
References: <248382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248382/commits/ffba3f19b5d8e15ed9ee6bf1bc33b133ae56deaa
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because apparently no one is maintaining it and I am de-facto netdata maintainer.
---
 pkgs/tools/system/netdata/go.d.plugin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/netdata/go.d.plugin.nix b/pkgs/tools/system/netdata/go.d.plugin.nix
index d53d3568457e..aebc633a5307 100644
--- a/pkgs/tools/system/netdata/go.d.plugin.nix
+++ b/pkgs/tools/system/netdata/go.d.plugin.nix
@@ -29,6 +29,6 @@ buildGoModule rec {
     homepage = "https://github.com/netdata/go.d.plugin";
     changelog = "https://github.com/netdata/go.d.plugin/releases/tag/v${version}";
     license = licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = [ maintainers.raitobezarius ];
   };
 }
