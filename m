From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] matrix-synapse.plugins.matrix-synapse-s3-storage-provider: add changelog to meta
Date: Tue, 15 Aug 2023 07:02:49 +0000
Message-ID: <249278.patch.19ca99a309b0@nixpkgs.nixlore.dev>
In-Reply-To: <249278@nixpkgs.nixlore.dev>
References: <249278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249278/commits/19ca99a309b03010648d350dff8809a787ad76e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix b/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
index 646dfc3728d1..6d8abb4cdd54 100644
--- a/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
+++ b/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
@@ -27,6 +27,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Synapse storage provider to fetch and store media in Amazon S3";
     homepage = "https://github.com/matrix-org/synapse-s3-storage-provider";
+    changelog = "https://github.com/matrix-org/synapse-s3-storage-provider/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ yuka ];
   };
