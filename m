From: "Arnav" <arnav@arnav.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add unzip patch mirror
Date: Mon, 27 Mar 2023 20:19:04 +0000
Message-ID: <223440.patch.4c67d4b6f261@nixpkgs.nixlore.dev>
In-Reply-To: <223440@nixpkgs.nixlore.dev>
References: <223440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223440/commits/4c67d4b6f261c728a86a4c8019f4f39c22a93c5f
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unzip/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
index f61bc9df66d5..24a242c7b20a 100644
--- a/pkgs/tools/archivers/unzip/default.nix
+++ b/pkgs/tools/archivers/unzip/default.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation rec {
         "https://sources.debian.org/data/main/u/unzip/6.0-27/debian/patches/28-cve-2022-0529-and-cve-2022-0530.patch"
 
         "https://web.archive.org/web/20230106200319/https://sources.debian.org/data/main/u/unzip/6.0-27/debian/patches/28-cve-2022-0529-and-cve-2022-0530.patch"
+
+        "https://gist.githubusercontent.com/arn7av/a8cca7480d54eb0c39e1f430bb7e5345/raw/6c5346247cfec4e8c341a408eb874507bfa5e387/28-cve-2022-0529-and-cve-2022-0530.patch"
       ];
       sha256 = "sha256-on79jElQ+z2ULWAq14RpluAqr9d6itHiZwDkKubBzTc=";
     })
