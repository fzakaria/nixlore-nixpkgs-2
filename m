From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5Packages.plasmaMobileGear: 22.11 -> 23.01.0
Date: Fri, 03 Feb 2023 01:57:09 +0000
Message-ID: <214284.rc1095274174@nixpkgs.nixlore.dev>
In-Reply-To: <214284.patch.3aa003ad21fe@nixpkgs.nixlore.dev>
References: <214284@nixpkgs.nixlore.dev> <214284.patch.3aa003ad21fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214284#discussion_r1095274174
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/srcs.nix b/pkgs/applications/plasma-mobile/srcs.nix
> @@ -4,195 +4,187 @@
> [...]
> +    version = "23.01.0";
>      src = fetchurl {
> -      url = "${mirror}/stable/plasma-mobile/22.11/telly-skout-22.11.tar.xz";
> -      sha256 = "0sfdia4jwcv24z5d3qykqv7ncr2c5v7ywq471nggwpcr22bwzn6x";
> -      name = "telly-skout-22.11.tar.xz";
> -    };
> -  };
> -  tokodon = {

[you have nothing to do, noting my frustration]

After taking time to integrate "correctly" in #170466, it seems tokodon is now its own project handled out of gear... *sigh*.

 - https://download.kde.org/stable/tokodon/
