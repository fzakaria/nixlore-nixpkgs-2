From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove `longkeyid` to fix eval
Date: Sat, 16 Jul 2022 00:08:10 +0000
Message-ID: <181661.patch.f65796b4bc89@nixpkgs.nixlore.dev>
In-Reply-To: <181661@nixpkgs.nixlore.dev>
References: <181661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181661/commits/f65796b4bc899ba4ec17306f070fd7dffa206f96
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2a1d5f99abdb..2fb788f41d44 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8944,7 +8944,6 @@
     githubId = 25083790;
     name = "Tomoya Otabi";
     keys = [{
-      longkeyid = "ed25519/0x9EA45A31DB994C53";
       fingerprint = "3D14 6004 004C F882 D519  6CD4 9EA4 5A31 DB99 4C53";
     }];
   };
