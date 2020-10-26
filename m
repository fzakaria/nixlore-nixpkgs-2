From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stale-bot: TL;DR tweak
Date: Mon, 26 Oct 2020 17:54:15 +0000
Message-ID: <101781.patch.e1a0f94ae74f@nixpkgs.nixlore.dev>
In-Reply-To: <101781@nixpkgs.nixlore.dev>
References: <101781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101781/commits/e1a0f94ae74fedbfcb398b7196a3653530b47f48
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tweak TL;DR a little to provide an empathetic springboard
to where we want people to land.
---
 .github/stale.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/stale.yml b/.github/stale.yml
index 045dbc9ff45d..b5e6ec93baf9 100644
--- a/.github/stale.yml
+++ b/.github/stale.yml
@@ -6,5 +6,5 @@ exemptLabels:
   - "2.status: never-stale"
 staleLabel: "2.status: stale"
 markComment: |
-  [Nixpkgs stale bot info](https://github.com/NixOS/nixpkgs/blob/master/.github/STALE-BOT.md)
+  I marked this as stale due to inactivity. &rarr; [More info](https://github.com/NixOS/nixpkgs/blob/master/.github/STALE-BOT.md)
 closeComment: false
