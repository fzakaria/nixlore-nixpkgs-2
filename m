From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update nixos/modules/services/web-apps/slskd.nix
Date: Tue, 23 May 2023 16:45:37 +0000
Message-ID: <233648.patch.68c5c054d53d@nixpkgs.nixlore.dev>
In-Reply-To: <233648@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648/commits/68c5c054d53de6b14f7c0f2ebb9bf46da6cc34a4
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/slskd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index c031b3573113..30beb7c93d28 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -80,6 +80,7 @@ in {
             url_base = mkOption {
               type = path;
               default = config.services.slskd.nginx.contextPath;
+              defaultText = "config.services.slskd.nginx.contextPath";
             };
           };
 
