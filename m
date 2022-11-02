From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/50] updateGolangSysHook: remove underscore
Date: Wed, 02 Nov 2022 22:49:20 +0000
Message-ID: <199243.patch.e363980f5a6b@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/e363980f5a6b1f6bd081979a27495e942d54e3e6
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/update-golang-sys-hook.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh b/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh
index f6c5cca8321c..3a8e58390cfb 100644
--- a/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh
+++ b/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh
@@ -1,6 +1,6 @@
-preConfigureHooks+=(_updateGolangSys)
+preConfigureHooks+=(updateGolangSys)
 
-_updateGolangSys() {
+updateGolangSys() {
     sed -i '/golang.org\/x\/sys/d' go.mod
     cat >>go.mod <<EOF
 require (
