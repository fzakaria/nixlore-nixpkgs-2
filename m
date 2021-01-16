From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update .github/workflows/no-channel.yml
Date: Sat, 16 Jan 2021 15:57:05 +0000
Message-ID: <109543.patch.531273c426c2@nixpkgs.nixlore.dev>
In-Reply-To: <109543@nixpkgs.nixlore.dev>
References: <109543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109543/commits/531273c426c200aeff046e7eb0cf2eb70c2b500f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cole Helbling <cole.e.helbling@outlook.com>
---
 .github/workflows/no-channel.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/no-channel.yml b/.github/workflows/no-channel.yml
index 97165f0b761c..fb9a95851f06 100644
--- a/.github/workflows/no-channel.yml
+++ b/.github/workflows/no-channel.yml
@@ -16,6 +16,6 @@ jobs:
         The nixos-* and nixpkgs-* branches are pushed to by the channel
         release script and should not be merged into directly.
 
-        Please target the equivalent release-* branch instead.
+        Please target the equivalent release-* branch or master instead.
         EOF
         exit 1
