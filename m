From: "Jan van den Berg" <git@koozz.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add package to top-level/all-packages
Date: Wed, 29 Jul 2020 13:30:00 +0000
Message-ID: <94173.patch.928969db7455@nixpkgs.nixlore.dev>
In-Reply-To: <94173@nixpkgs.nixlore.dev>
References: <94173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94173/commits/928969db7455ae07108031f45fcd680cf5690260
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31d9ae88190a..dfe199a27e4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2120,6 +2120,8 @@ in
 
   metabase = callPackage ../servers/metabase { };
 
+  mgit = callPackage ../development/tools/misc/mgit { };
+
   midicsv = callPackage ../tools/audio/midicsv { };
 
   mididings = callPackage ../tools/audio/mididings { };
