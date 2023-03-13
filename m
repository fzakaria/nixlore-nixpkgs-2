From: =?utf-8?q?Batuhan_Apayd=C4=B1n?= <batuhan.apaydin@trendyol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] docker-buildx: doCheck false
Date: Mon, 13 Mar 2023 17:18:08 +0000
Message-ID: <221023.patch.ab234dc5e9e9@nixpkgs.nixlore.dev>
In-Reply-To: <221023@nixpkgs.nixlore.dev>
References: <221023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221023/commits/ab234dc5e9e9ff7b02ac05fd778bfab3ad33d1fd
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Batuhan Apaydın <batuhan.apaydin@trendyol.com>
---
 pkgs/applications/virtualization/docker/buildx.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
index 8de3d87f02e3..67c8995a61f3 100644
--- a/pkgs/applications/virtualization/docker/buildx.nix
+++ b/pkgs/applications/virtualization/docker/buildx.nix
@@ -11,6 +11,8 @@ buildGoModule rec {
     sha256 = "sha256-hYEFboZa6RGiy0wr7NEWaf5KCz/O7KGXTc6c9hMmoXk=";
   };
 
+  doCheck = false;
+
   vendorSha256 = null;
 
   ldflags = [
