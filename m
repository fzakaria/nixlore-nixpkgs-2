From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gps3: 0.33.3 -> unstable-2017-11-01
Date: Mon, 11 Sep 2023 14:07:10 +0000
Message-ID: <254492.rc1321614320@nixpkgs.nixlore.dev>
In-Reply-To: <254492.patch.0cc35e3eac14@nixpkgs.nixlore.dev>
References: <254492@nixpkgs.nixlore.dev> <254492.patch.0cc35e3eac14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254492#discussion_r1321614320
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gps3/default.nix b/pkgs/development/python-modules/gps3/default.nix
> @@ -5,13 +5,13 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "onkelbeh";
> +    owner = "wadda";
>      repo = pname;
> -    rev = version;
> -    sha256 = "0a0qpk7d2b1cld58qcdn6bxrkil6ascs51af01dy4p83062h1hi6";
> +    rev = "91adcd7073b891b135b2a46d039ce2125cf09a09";
> +    sha256 = "sha256-sVK61l8YunKAGFTSAq/m5aUGFfnizwhqTYbdznBIKfk=";

```suggestion
    hash = "sha256-sVK61l8YunKAGFTSAq/m5aUGFfnizwhqTYbdznBIKfk=";
```
see https://nixos.org/manual/nixpkgs/stable/#fetchurl
