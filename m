From: "Karthik Iyengar" <hello@kiyengar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unipicker: unstable-2018-07-10 -> 2.0.1
Date: Mon, 12 Apr 2021 21:42:34 +0000
Message-ID: <119266.patch.89f7a2a5aa4d@nixpkgs.nixlore.dev>
In-Reply-To: <119266@nixpkgs.nixlore.dev>
References: <119266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119266/commits/89f7a2a5aa4d21ec1a677549ce5bd01417a82d72
X-GitHub-Login: karthikiyengar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/unipicker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/unipicker/default.nix b/pkgs/applications/misc/unipicker/default.nix
index fc47a872848f..7ec284f402d1 100644
--- a/pkgs/applications/misc/unipicker/default.nix
+++ b/pkgs/applications/misc/unipicker/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
    pname = "unipicker";
-   version = "unstable-2018-07-10";
+   version = "2.0.1";
 
    src = fetchFromGitHub {
       owner = "jeremija";
       repo = pname;
-      rev = "767571c87cdb1e654408d19fc4db98e5e6725c04";
+      rev = "v${version}";
       sha256 = "1k4v53pm3xivwg9vq2kndpcmah0yn4679r5jzxvg38bbkfdk86c1";
    };
 
