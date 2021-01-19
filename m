From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bobcat: 5.05.00 -> 5.07.00
Date: Tue, 19 Jan 2021 04:59:05 +0000
Message-ID: <109895.patch.a2783eafbd95@nixpkgs.nixlore.dev>
In-Reply-To: <109895@nixpkgs.nixlore.dev>
References: <109895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109895/commits/a2783eafbd956e2211a40a96a1d27c705cbe0ec6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/bobcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/bobcat/default.nix b/pkgs/development/libraries/bobcat/default.nix
index 5473801f85d2..6834502b80e1 100644
--- a/pkgs/development/libraries/bobcat/default.nix
+++ b/pkgs/development/libraries/bobcat/default.nix
@@ -4,10 +4,10 @@
 
 stdenv.mkDerivation rec {
   pname = "bobcat";
-  version = "5.05.00";
+  version = "5.07.00";
 
   src = fetchFromGitLab {
-    sha256 = "sha256:14lvxzkxmkk54s97ah996m6s1wbw1g3iwawbhsf8qw7sf75vlp1h";
+    sha256 = "sha256-TRhAUwq4MjUZMgHnr+J4V8n59mEn2Wc80JtpJynSGEQ=";
     domain = "gitlab.com";
     rev = version;
     repo = "bobcat";
