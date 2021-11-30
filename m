From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.grnet: init for gr 3.8, 3.9
Date: Tue, 30 Nov 2021 19:56:26 +0000
Message-ID: <147847.rc759613965@nixpkgs.nixlore.dev>
In-Reply-To: <147847.rc759603262@nixpkgs.nixlore.dev>
References: <147847@nixpkgs.nixlore.dev> <147847.rc759603262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147847#discussion_r759613965
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/grnet/default.nix b/pkgs/development/gnuradio-modules/grnet/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "3.9" = "e6dfd140cfda715de9bcef4c1116fcacfeb0c606";
> +  }.${gnuradio.versionAttr.major};
> +  src = fetchFromGitHub {
> +    owner = "ghostop14";
> +    repo = "gr-grnet";
> +    rev = "${version}";
> +    sha256 = {
> +      "3.7" = "0000000000000000000000000000000000000000000=";

Seems like the dependency `python27Packages.jinja2` is fixed. I'll rebase to the master branch and fill this.
