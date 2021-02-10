From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/hercules-ci-agent: Add myself to meta.maintainers
Date: Wed, 10 Feb 2021 09:40:23 +0000
Message-ID: <112637.patch.460ba46a4a2d@nixpkgs.nixlore.dev>
In-Reply-To: <112637@nixpkgs.nixlore.dev>
References: <112637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112637/commits/460ba46a4a2d69bebf5ed67ee7ab864b4fa411f2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/hercules-ci-agent/default.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
index 3ac207d759a9..e8a42e59de0d 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
@@ -80,4 +80,6 @@ in
 
     users.groups.hercules-ci-agent = { };
   };
+
+  meta.maintainers = [ lib.maintainers.roberth ];
 }
