From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] foreman: add more platform support
Date: Sun, 26 Sep 2021 11:02:26 +0000
Message-ID: <139527.patch.983c209630e7@nixpkgs.nixlore.dev>
In-Reply-To: <139527@nixpkgs.nixlore.dev>
References: <139527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139527/commits/983c209630e73a8e9ebceab448d64bb8f708ebda
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
https://www.moncefbelyamani.com/understanding-the-gemfile-lock-file/

Apparently you now have to manually add all the platforms that a gem is
supported on.

(cherry picked from commit cda1e49784034826eb04a67cfe6fff5e226cc609)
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
