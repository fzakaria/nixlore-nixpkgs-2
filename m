From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_mangohud:_0.6.1_=E2=86=92_0.6.3?=
Date: Sat, 19 Jun 2021 20:49:47 +0000
Message-ID: <127469.rc654838756@nixpkgs.nixlore.dev>
In-Reply-To: <127469.patch.0bf03aee8985@nixpkgs.nixlore.dev>
References: <127469@nixpkgs.nixlore.dev> <127469.patch.0bf03aee8985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127469#discussion_r654838756
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -61,7 +77,7 @@ stdenv.mkDerivation rec {
>          glxinfo
>          gnugrep
>          gnused
> -        pciutils

`pciutils` is no longer needed:
https://github.com/flightlessmango/MangoHud/commit/f8fa73daf2748c69d1cb79916edb9f515e016b99#diff-77743d25e8e941dd6c2a92d819b80cfc171108ef8f088cebdaad2b45ad39c928L612-L613
