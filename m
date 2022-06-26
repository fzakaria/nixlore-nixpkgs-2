From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] schleuder-cli: allow running on aarch64-linux
Date: Sun, 26 Jun 2022 22:35:19 +0000
Message-ID: <179259.patch.b091bae60a0f@nixpkgs.nixlore.dev>
In-Reply-To: <179259@nixpkgs.nixlore.dev>
References: <179259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179259/commits/b091bae60a0fe244d38bb20f84fc0b86e6a29aa8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/schleuder/cli/Gemfile.lock | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/schleuder/cli/Gemfile.lock b/pkgs/tools/security/schleuder/cli/Gemfile.lock
index bd47b9df7f9a..3eead9459e05 100644
--- a/pkgs/tools/security/schleuder/cli/Gemfile.lock
+++ b/pkgs/tools/security/schleuder/cli/Gemfile.lock
@@ -12,10 +12,11 @@ GEM
     thor (0.20.3)
 
 PLATFORMS
+  aarch64-linux
   x86_64-linux
 
 DEPENDENCIES
   schleuder-cli!
 
 BUNDLED WITH
-   2.3.6
+   2.3.9
