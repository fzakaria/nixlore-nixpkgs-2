From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foreman: add more platform support
Date: Sat, 25 Sep 2021 17:13:13 +0000
Message-ID: <139456.patch.cda1e4978403@nixpkgs.nixlore.dev>
In-Reply-To: <139456@nixpkgs.nixlore.dev>
References: <139456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139456/commits/cda1e49784034826eb04a67cfe6fff5e226cc609
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
https://www.moncefbelyamani.com/understanding-the-gemfile-lock-file/

Apparently you now have to manually add all the platforms that a gem is
supported on.
---
 pkgs/tools/system/foreman/Gemfile.lock | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/system/foreman/Gemfile.lock b/pkgs/tools/system/foreman/Gemfile.lock
index 1bafc658cbc0..dac60786a63f 100644
--- a/pkgs/tools/system/foreman/Gemfile.lock
+++ b/pkgs/tools/system/foreman/Gemfile.lock
@@ -4,6 +4,10 @@ GEM
     foreman (0.87.2)
 
 PLATFORMS
+  aarch64-darwin
+  aarch64-linux
+  ruby
+  x86_64-darwin
   x86_64-linux
 
 DEPENDENCIES
