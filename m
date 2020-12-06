From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: wrapper updating an addon perserves addon settings
Date: Sun, 06 Dec 2020 07:21:39 +0000
Message-ID: <106000.rc536976557@nixpkgs.nixlore.dev>
In-Reply-To: <106000.patch.1c8c134972b6@nixpkgs.nixlore.dev>
References: <106000@nixpkgs.nixlore.dev> <106000.patch.1c8c134972b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106000#discussion_r536976557
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -319,18 +334,16 @@ let
> [...]
>          mkdir -p $out/lib/${firefoxLibName}/distribution/extensions
> 
> -        for i in ${toString extensions}; do
> -          ln -s -t $out/lib/${firefoxLibName}/distribution/extensions $i/*
> -        done
> +        # for i in ${toString extensions}; do
> +        #   ln -s -t $out/lib/${firefoxLibName}/distribution/extensions $i/*
> +        # done

Dead code?

```suggestion
```
