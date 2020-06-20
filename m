From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] Add toshiba-swanky to CI
Date: Sat, 20 Jun 2020 11:12:01 +0000
Message-ID: <91160.patch.111d7e8138a7@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/111d7e8138a7471ded9325c1a138d3409dbc8937
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/default.nix b/default.nix
index c5eb0fa4982f..17612ce0897e 100644
--- a/default.nix
+++ b/default.nix
@@ -44,4 +44,6 @@ in
   microsoft-surface-pro-3 = buildProfile ./microsoft/surface-pro/3;
 
   pcengines-apu = buildProfile ./pcengines/apu;
+
+  toshiba-swanky = buildProfile ./toshiba/swanky;
 }
