From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/50] guardian-agent: fix build on aarch64-darwin
Date: Wed, 02 Nov 2022 22:48:39 +0000
Message-ID: <199243.patch.84beb9edd1f7@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/84beb9edd1f7d8589eb0f12800f365b0a119598c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/guardian-agent/deps.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/guardian-agent/deps.nix b/pkgs/tools/networking/guardian-agent/deps.nix
index 950a346ce8be..782180f97a61 100644
--- a/pkgs/tools/networking/guardian-agent/deps.nix
+++ b/pkgs/tools/networking/guardian-agent/deps.nix
@@ -32,8 +32,8 @@
     fetch = {
       type = "git";
       url = "https://go.googlesource.com/sys";
-      rev = "04f50cda93cbb67f2afa353c52f342100e80e625";
-      sha256 = "0hmfsz9y1ingwsn482hlzzmzs7kr3cklm0ana0mbdk70isw2bxnw";
+      rev = "v0.1.0";
+      sha256 = "sha256-Lv7tHLADCIJTSyKGz+WQ05QSpXnZGSDeNixX8hiiF8Q=";
     };
   }
   {
