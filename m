From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackneyed: 0.8.2 -> 0.9.1
Date: Fri, 03 Nov 2023 13:45:13 +0000
Message-ID: <257545.rc1381703938@nixpkgs.nixlore.dev>
In-Reply-To: <257545.patch.562376398d41@nixpkgs.nixlore.dev>
References: <257545@nixpkgs.nixlore.dev> <257545.patch.562376398d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257545#discussion_r1381703938
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/hackneyed/default.nix b/pkgs/data/icons/hackneyed/default.nix
> @@ -1,27 +1,30 @@
> [...]
>    enableParallelBuilding = true;
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "INKSCAPE=${inkscape}/bin/inkscape"
> +    "INSTALL=install"
> +    "XCURSORGEN=${xcursorgen}/bin/xcursorgen"

```suggestion
    "XCURSORGEN=xcursorgen"
```
