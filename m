From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Thu, 24 Aug 2023 17:59:58 +0000
Message-ID: <225191.c1692174106@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1692174106
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mmlb, do you have an alternative source for `gnatboot-4.1`? Gentoo seems to have moved it elsewhere and I can't find the new URL. I was hoping it would still be in ofborg's cache, but apparently it is not.
> 
> ```
> trying https://ftp.snt.utwente.nl/pub/os/linux/gentoo/distfiles/gnatboot-4.1-amd64.tar.bz2
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> copying path '/nix/store/rhx3c6qvnp8jss777q8znmsifcfy0cw3-source-highlight-3.1.9-dev' from 'https://cache.nixos.org'...
>   0   196    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404
> trying https://distfiles.gentoo.org/distfiles/gnatboot-4.1-amd64.tar.bz2
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0   302    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404
> trying https://mirrors.kernel.org/gentoo/distfiles/gnatboot-4.1-amd64.tar.bz2
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> copying path '/nix/store/skylwyykbfnvhq7qssywi0ggwv2ffmm6-python3.10-pyelftools-0.29' from 'https://cache.nixos.org'...
> copying path '/nix/store/md052k6fr3ka5p6bbg238qhjrhya1p7j-python3-3.10.12-env' from 'https://cache.nixos.org'...
>   0   369    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> curl: (22) The requested URL returned error: 404
> error: cannot download source from any mirror
> error: builder for '/nix/store/5y0088vk3h5y9hhmcdd55nw52y7irr88-source.drv' failed with exit code 1;
>        last 10 log lines:
>        >                                  Dload  Upload   Total   Spent    Left  Speed
>        >   0   302    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
>        > curl: (22) The requested URL returned error: 404
>        >
>        > trying https://mirrors.kernel.org/gentoo/distfiles/gnatboot-4.1-amd64.tar.bz2
>        >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>        >                                  Dload  Upload   Total   Spent    Left  Speed
>        >   0   369    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
>        > curl: (22) The requested URL returned error: 404
>        > error: cannot download source from any mirror
>        For full logs, run 'nix log /nix/store/5y0088vk3h5y9hhmcdd55nw52y7irr88-source.drv'.
> ```

I do not have one up any where atm but would be fine with a quick GH repo with a release that contains the tarball.
