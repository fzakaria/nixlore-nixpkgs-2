From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g810-led: init at 0.4.2
Date: Mon, 23 Nov 2020 15:45:23 +0000
Message-ID: <92119.rc528799629@nixpkgs.nixlore.dev>
In-Reply-To: <92119.patch.5be3578ed222@nixpkgs.nixlore.dev>
References: <92119@nixpkgs.nixlore.dev> <92119.patch.5be3578ed222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92119#discussion_r528799629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/g810-led/default.nix b/pkgs/misc/g810-led/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Linux LED controller for Logitech G213, G410, G413, G512, G513, G610, G810, G815, G910 and GPRO Keyboards";
> +    homepage = src.meta.homepage;
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.samuelgrf ];

```suggestion
    maintainers = with maintainers; [ samuelgrf ];
```
