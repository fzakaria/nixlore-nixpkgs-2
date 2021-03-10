From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Wed, 10 Mar 2021 23:58:06 +0000
Message-ID: <106599.rc591966713@nixpkgs.nixlore.dev>
In-Reply-To: <106599.patch.2d08e55e9b8f@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.patch.2d08e55e9b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r591966713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/ais/default.nix b/pkgs/development/gnuradio-modules/ais/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    log4cpp
> +  ];
> +
> +  meta = with lib; {
> +    description = "Gnuradio block for ais";
> +    homepage = "https://github.com/bistromath/gr-ais";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
