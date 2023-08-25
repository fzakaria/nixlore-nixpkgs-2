From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wafHook: fix missing header id
Date: Fri, 25 Aug 2023 00:08:49 +0000
Message-ID: <251264.patch.e09580470288@nixpkgs.nixlore.dev>
In-Reply-To: <251264@nixpkgs.nixlore.dev>
References: <251264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251264/commits/e0958047028818d6fa68de6143a493da5c5191b8
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/waf.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/hooks/waf.section.md b/doc/hooks/waf.section.md
index ad48586b064de..8cacb30ea85f6 100644
--- a/doc/hooks/waf.section.md
+++ b/doc/hooks/waf.section.md
@@ -4,7 +4,7 @@
 
 In Nixpkgs, `wafHook` overrides the default configure, build, and install phases.
 
-## Variables controlling wafHook
+## Variables controlling wafHook {#variablesControllingWafHook}
 
 ### `wafPath` {#wafPath}
 
