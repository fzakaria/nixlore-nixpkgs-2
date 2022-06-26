From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] schleuder: allow running on aarch64-linux
Date: Sun, 26 Jun 2022 22:35:18 +0000
Message-ID: <179259.patch.81fe5f1b2f01@nixpkgs.nixlore.dev>
In-Reply-To: <179259@nixpkgs.nixlore.dev>
References: <179259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179259/commits/81fe5f1b2f01e12874974b654bf51cdc01d32588
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/schleuder/Gemfile.lock | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/schleuder/Gemfile.lock b/pkgs/tools/security/schleuder/Gemfile.lock
index 79c6287580d1..7f15bb7bd717 100644
--- a/pkgs/tools/security/schleuder/Gemfile.lock
+++ b/pkgs/tools/security/schleuder/Gemfile.lock
@@ -76,6 +76,7 @@ GEM
     zeitwerk (2.6.0)
 
 PLATFORMS
+  aarch64-linux
   x86_64-linux
 
 DEPENDENCIES
