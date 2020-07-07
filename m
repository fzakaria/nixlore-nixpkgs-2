From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] reword to strongly suggest
Date: Tue, 07 Jul 2020 17:59:43 +0000
Message-ID: <92612.patch.71d89d61c80c@nixpkgs.nixlore.dev>
In-Reply-To: <92612@nixpkgs.nixlore.dev>
References: <92612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92612/commits/71d89d61c80caf2f688c33cf7dc59450d05d31bf
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is since for some reviewers, memory usage is fencing off it's usage
---
 .github/PULL_REQUEST_TEMPLATE.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 2b672e6ba102..4586ea874e1e 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -18,7 +18,7 @@ Reviewing guidelines: https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/do
 ###### Things done
 
 <!-- 
-Requirements: 
+It is strongly suggested to use `nipkgs-review`:
 - install `nixpkgs-review` for good with `nix-env -f '<nixpkgs>' -iA nixpkgs-review`
 - consult usage documentation: https://github.com/Mic92/nixpkgs-review#usage
 -->
