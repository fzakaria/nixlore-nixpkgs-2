From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] apple/macbookpro/11-5: Add to tests
Date: Sat, 20 Jun 2020 11:11:53 +0000
Message-ID: <91160.patch.4470239d635e@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/4470239d635e06eaa92e4421a0454130f735b1f0
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/default.nix b/default.nix
index bf722111446b..c5eb0fa4982f 100644
--- a/default.nix
+++ b/default.nix
@@ -28,6 +28,7 @@ in
   apple-macbook-air-4 = buildProfile ./apple/macbook-air/4;
   apple-macbook-air-6 = buildProfile ./apple/macbook-air/6;
   apple-macbook-pro-10-1 = buildProfile ./apple/macbook-pro/10-1;
+  apple-macbook-pro-11-5 = buildProfile ./apple/macbook-pro/11-5;
   apple-macbook-pro-12-1 = buildProfile ./apple/macbook-pro/12-1;
 
   dell-xps-15-9550 = buildProfile ./dell/xps/15-9550;
