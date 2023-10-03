From: "John Children" <john.children@cambridgequantum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tempo: enable darwin build
Date: Tue, 03 Oct 2023 16:23:00 +0000
Message-ID: <258826.patch.61894e23d663@nixpkgs.nixlore.dev>
In-Reply-To: <258826@nixpkgs.nixlore.dev>
References: <258826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258826/commits/61894e23d6632e7159625a8777e83315f05a74c2
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tempo publishes releases for both amd64 and arm64 darwin so should not
be an issue to build for this platform.
---
 pkgs/servers/tracing/tempo/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/tracing/tempo/default.nix b/pkgs/servers/tracing/tempo/default.nix
index 8681e704130e..2a992d01ad6a 100644
--- a/pkgs/servers/tracing/tempo/default.nix
+++ b/pkgs/servers/tracing/tempo/default.nix
@@ -38,6 +38,5 @@ buildGoModule rec {
     license = licenses.asl20;
     homepage = "https://grafana.com/oss/tempo/";
     maintainers = with maintainers; [ willibutz ];
-    platforms = platforms.linux;
   };
 }
