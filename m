From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-sct: 20180605-eb1e851 -> unstable-2022-01-32
Date: Wed, 01 Jun 2022 00:21:52 +0000
Message-ID: <175451.rc886226817@nixpkgs.nixlore.dev>
In-Reply-To: <175451.patch.7844de536be8@nixpkgs.nixlore.dev>
References: <175451@nixpkgs.nixlore.dev> <175451.patch.7844de536be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175451#discussion_r886226817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/go-sct/default.nix b/pkgs/tools/X11/go-sct/default.nix
> @@ -1,27 +1,33 @@
> [...]
> +  ldflags = [ "-s" "-w" ];
>  
>    meta = with lib; {
>      description = "Color temperature setting library and CLI that operates in a similar way to f.lux and Redshift";
> +    homepage = "https://github.com/d4l3k/go-sct";
>      license = licenses.mit;
>      maintainers = with maintainers; [ cstrahan ];
>      platforms = platforms.linux ++ platforms.windows;

```suggestion
```
Go does not work on windows.
