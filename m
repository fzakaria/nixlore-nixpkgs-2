From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.isgx: 2.11 -> 2.14
Date: Mon, 30 Aug 2021 17:07:46 +0000
Message-ID: <136185.rc698658566@nixpkgs.nixlore.dev>
In-Reply-To: <136185.patch.a21d746854b2@nixpkgs.nixlore.dev>
References: <136185@nixpkgs.nixlore.dev> <136185.patch.a21d746854b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136185#discussion_r698658566
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/isgx/default.nix b/pkgs/os-specific/linux/isgx/default.nix
> @@ -2,28 +2,15 @@
> [...]
> -    hash = "sha256-zZ0FgCx63LCNmvQ909O27v/o4+93gefhgEE/oDr/bHw=";
> +    rev = "sgx_diver_${version}"; # Typo is upstream's.
> +    sha256 = "0kbbf2inaywp44lm8ig26mkb36jq3smsln0yp6kmrirdwc3c53mi";
>    };
>  
> -  patches = [
> -    # Fixes build with kernel >= 5.8
> -    (fetchpatch {

`fetchpatch` in the first line is unused now and should be removed.
