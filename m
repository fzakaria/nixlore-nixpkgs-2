From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add support for gnuradio on darwin
Date: Wed, 26 Oct 2022 13:46:35 +0000
Message-ID: <197639.rc1005707446@nixpkgs.nixlore.dev>
In-Reply-To: <197639.rc1004875369@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev> <197639.rc1004875369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639#discussion_r1005707446
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
> @@ -37,7 +38,9 @@ in {
>    inherit gnuradio;
>    inherit (gnuradio) python;
>  
> -  osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix { };
> +  osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix {
> +    inherit darwin;

Yes, you are right, the lines are not needed.
