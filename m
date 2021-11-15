From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.6.3 -> 10.6.5
Date: Mon, 15 Nov 2021 03:14:59 +0000
Message-ID: <145127.c968499767@nixpkgs.nixlore.dev>
In-Reply-To: <145127@nixpkgs.nixlore.dev>
References: <145127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145127#issuecomment-968499767
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat how about this:
```diff
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index fca5d376094..b4aeaadf2e8 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -45,7 +45,6 @@ let
               jobs.ghc.x86_64-darwin
               jobs.git.x86_64-darwin
               jobs.go.x86_64-darwin
-              jobs.mariadb.x86_64-darwin
               jobs.nix.x86_64-darwin
               jobs.nixpkgs-review.x86_64-darwin
               jobs.nix-info.x86_64-darwin
@@ -136,7 +135,6 @@ let
               jobs.nix-info.x86_64-darwin
               jobs.nix-info-tested.x86_64-darwin
               jobs.git.x86_64-darwin
-              jobs.mariadb.x86_64-darwin
               jobs.vim.x86_64-darwin
               jobs.inkscape.x86_64-darwin
               jobs.qt5.qtmultimedia.x86_64-darwin
```

it builds fine with clang 7 and 12 on x86_64-linux
