From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@enlambda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update .github/workflows/backport.yml
Date: Thu, 07 Oct 2021 09:27:43 +0000
Message-ID: <140848.patch.4b470294dece@nixpkgs.nixlore.dev>
In-Reply-To: <140848@nixpkgs.nixlore.dev>
References: <140848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140848/commits/4b470294decec0471fcf96ce1e6afb276a05aa2e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/backport.yml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index 9b412091e663..8efebeab8455 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -11,7 +11,6 @@ jobs:
       - uses: actions/checkout@v2
         with:
           # required to find all branches
-          fetch-depth: 0
           ref: ${{ github.event.pull_request.head.sha }}
       - name: Create backport PRs
         uses: zeebe-io/backport-action@v0.0.6
