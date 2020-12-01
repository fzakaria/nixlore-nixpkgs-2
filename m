From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minio: 2020-10-18T21-54-12Z -> 2020-11-25T22-36-25Z
Date: Tue, 01 Dec 2020 02:16:21 +0000
Message-ID: <105529.patch.8703bcdea1d7@nixpkgs.nixlore.dev>
In-Reply-To: <105529@nixpkgs.nixlore.dev>
References: <105529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105529/commits/8703bcdea1d7f41fa59b8dfdf00dc9cfd1ca65b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/minio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index 32dee6460df7..b99ffddf6f35 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "minio";
-  version = "2020-10-18T21-54-12Z";
+  version = "2020-11-25T22-36-25Z";
 
   src = fetchFromGitHub {
     owner = "minio";
     repo = "minio";
     rev = "RELEASE.${version}";
-    sha256 = "0yva6hwfczq0apg8cl0xvm5xzyazxnic4bh2xxm1nq4iqw2p2177";
+    sha256 = "0wrn9x1r4i950l82fwydyxgwipczx7wdr3gw3rmhzy0nwnyi8nw7";
   };
 
-  vendorSha256 = "185njxpaynnq8yydmkdh1sf6x924p69w7brqwl42ny1gylwv2chp";
+  vendorSha256 = "0yca8lxlhn02yyp61cz148py3dyksdfvqhiq32l4vfr7vyrnf63x";
 
   doCheck = false;
 
