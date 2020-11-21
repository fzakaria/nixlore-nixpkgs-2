From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynac: use python3 instead of python2
Date: Sat, 21 Nov 2020 11:49:04 +0000
Message-ID: <104476.rc528187047@nixpkgs.nixlore.dev>
In-Reply-To: <104476.rc528174790@nixpkgs.nixlore.dev>
References: <104476@nixpkgs.nixlore.dev> <104476.rc528174790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104476#discussion_r528187047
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

Makes sense. And what about `ncurses`? How does that relate to the python3 switch?
