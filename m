From: "Casey Marshall" <git@cmars.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xhyve: 20191001 -> 20210203
Date: Fri, 18 Jun 2021 20:22:09 +0000
Message-ID: <127406.patch.70ef0a4c5b13@nixpkgs.nixlore.dev>
In-Reply-To: <127406@nixpkgs.nixlore.dev>
References: <127406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127406/commits/70ef0a4c5b137cb175d6928b267b2b75e9b1a6a5
X-GitHub-Login: cmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating fixes xhyve problems on Big Sur, see
https://github.com/machyve/xhyve/pull/200 for example.
---
 pkgs/applications/virtualization/xhyve/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/xhyve/default.nix b/pkgs/applications/virtualization/xhyve/default.nix
index db9a7ef82577..f093e94696cf 100644
--- a/pkgs/applications/virtualization/xhyve/default.nix
+++ b/pkgs/applications/virtualization/xhyve/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xhyve";
-  version = "20191001";
+  version = "20210203";
 
   src = fetchFromGitHub {
     owner = "machyve";
     repo = "xhyve";
-    rev = "1f46a3d0bbeb6c90883f302425844fcc3800a776";
-    sha256 = "0mm9xa0v6n7xl2qypnppq5abdncd31vffiklrhcrlni5ymyh9ia5";
+    rev = "83516a009c692ea5d2993d1071e68d05d359b11e";
+    sha256 = "1pjdg4ppy6qh3vr1ls5zyw3jzcvwny9wydnmfpadwij1hvns7lj3";
   };
 
   buildInputs = [ Hypervisor vmnet xpc libobjc zlib ];
