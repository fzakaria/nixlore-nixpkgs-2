From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: Put emphasis on switch to draft PR
Date: Tue, 11 Jul 2023 01:25:13 +0000
Message-ID: <242745.patch.8c3af9128207@nixpkgs.nixlore.dev>
In-Reply-To: <242745@nixpkgs.nixlore.dev>
References: <242745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242745/commits/8c3af9128207e743eb636421eb41c949913b598e
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always wondered why I regularly got pinged by various staging changes
and now recently got bitten by the same thing in a pull request that I
rebased against staging.

To make sure to avoid something like this, I actually did read
CONTRIBUTING.md but apparently not careful enough so I missed (for some
reason in plain sight) the part about converting the pull request to
draft.

While I probably won't make that mistake again in the future, others
might miss this point as well and since it's IMHO also the most
important point, I decided to put emphasis on it so it's even more
unlikely to miss.

Signed-off-by: aszlig <aszlig@nix.build>
---
 CONTRIBUTING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index f318f19ead39..c62300d6a433 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -78,7 +78,7 @@ rebasing, care must be taken to include only the intended changes, otherwise
 many CODEOWNERS will be inadvertently requested for review. To achieve this,
 rebasing should not be performed directly on the target branch, but on the merge
 base between the current and target branch. As an additional precautionary measure,
-you should temporarily mark the PR as draft for the duration of the operation.
+**you should temporarily mark the PR as draft for the duration of the operation**.
 This reduces the probability of mass-pinging people. (OfBorg might still
 request a couple of persons for reviews though.)
 
