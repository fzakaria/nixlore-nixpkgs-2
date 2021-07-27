From: "Smittyvb" <me@smitop.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] CONTRIBUTING.md: fix link to COPYING
Date: Tue, 27 Jul 2021 12:42:32 +0000
Message-ID: <131681.patch.d3841d1e7bcf@nixpkgs.nixlore.dev>
In-Reply-To: <131681@nixpkgs.nixlore.dev>
References: <131681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131681/commits/d3841d1e7bcfe061800816f1b414288bc04b4663
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current link 404s when viewed on GitHub due to using a relative
path that refers to an upper directory.
---
 CONTRIBUTING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 5cf674ab10a2..0219aec7f528 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -1,7 +1,7 @@
 # How to contribute
 
 Note: contributing implies licensing those contributions
-under the terms of [COPYING](../COPYING), which is an MIT-like license.
+under the terms of [COPYING](COPYING), which is an MIT-like license.
 
 ## Opening issues
 
