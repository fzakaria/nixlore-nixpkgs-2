From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fac-build: init at 0.5.3
Date: Sun, 13 Sep 2020 07:02:25 +0000
Message-ID: <97868.rc487491418@nixpkgs.nixlore.dev>
In-Reply-To: <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
References: <97868@nixpkgs.nixlore.dev> <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97868#discussion_r487491418
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/fac/default.nix b/pkgs/development/tools/build-managers/fac/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      complaining about them or giving an incorrect build. Currently, fac
> +      only runs on linux systems, but on those systems it is incredibly
> +      easy to use!
> +    '';
> +    homepage = "https://physics.oregonstate.edu/~roundyd/fac";
> +    license = [ licenses.gpl2 ];
> +    platforms = platforms.linux;
> +    maintainers = maintainers.dpercy;

```suggestion
    maintainers = [ maintainers.dpercy ];
```
