From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kjv: 2018-12-25 -> 2021-03-11
Date: Sun, 04 Jul 2021 11:27:46 +0000
Message-ID: <129227.rc663489377@nixpkgs.nixlore.dev>
In-Reply-To: <129227.rc663482776@nixpkgs.nixlore.dev>
References: <129227@nixpkgs.nixlore.dev> <129227.rc663482776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129227#discussion_r663489377
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -1,43 +1,41 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
>  
>    meta = with lib; {
>      description = "The Bible, King James Version";
>      homepage = "https://github.com/bontibon/kjv";
> -    license = licenses.publicDomain;
> -    maintainers = [ maintainers.jtobin ];
> +    license = licenses.unlicense;

AFAIK the difference is that the Unlicense specifies limitations on liability and warranty.
I made this change because the [LICENSE file in kjv's repo](https://github.com/bontibon/kjv/blob/108595dcbb9bb12d40e0309f029b6fb3ccd81309/LICENSE) contains the Unlicense.

I am not a lawyer and this is not legal advice.
