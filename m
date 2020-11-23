From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynac: use python3 instead of python2
Date: Mon, 23 Nov 2020 21:26:21 +0000
Message-ID: <104476.rc529006600@nixpkgs.nixlore.dev>
In-Reply-To: <104476.rc528174790@nixpkgs.nixlore.dev>
References: <104476@nixpkgs.nixlore.dev> <104476.rc528174790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104476#discussion_r529006600
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pynac/default.nix b/pkgs/applications/science/math/pynac/default.nix
> @@ -4,8 +4,9 @@
>  , pkgconfig
>  , flint
>  , gmp
> -, python2
> +, python3
>  , singular

Thanks for investigating! This seems very odd, but since it seems to be necessary for the build I agree that we can just leave it.
