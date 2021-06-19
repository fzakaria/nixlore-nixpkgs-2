From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_mangohud:_0.6.1_=E2=86=92_0.6.3?=
Date: Sat, 19 Jun 2021 20:51:26 +0000
Message-ID: <127469.rc654838886@nixpkgs.nixlore.dev>
In-Reply-To: <127469.patch.0bf03aee8985@nixpkgs.nixlore.dev>
References: <127469@nixpkgs.nixlore.dev> <127469.patch.0bf03aee8985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127469#discussion_r654838886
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
> +        lsof

`lsof` is required now:
https://github.com/flightlessmango/MangoHud/commit/48cf66630b2330071851f45351300ae9a1a559ef#diff-3454b244a6938af5e3c9c0d5e12d77cbda297a34aaa70e7f0841dd6678a5e735R79
