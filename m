From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2020.20210408 -> 2020.20210324 (tlnet-final)
Date: Fri, 30 Apr 2021 19:31:26 +0000
Message-ID: <119697.rc624142573@nixpkgs.nixlore.dev>
In-Reply-To: <119697.patch.d5ef746b5bf0@nixpkgs.nixlore.dev>
References: <119697@nixpkgs.nixlore.dev> <119697.patch.d5ef746b5bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119697#discussion_r624142573
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -112,11 +112,12 @@ let
>        # (https://tug.org/historic/).
>        urlPrefixes = args.urlPrefixes or [
>          # tlnet-final snapshot
> -        #"http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2019/tlnet-final/archive"
> -        #"ftp://tug.org/texlive/historic/2019/tlnet-final/archive"
> +        "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2019/tlnet-final/archive"

```suggestion
        "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${bin.texliveYear}/tlnet-final/archive"
```
It should be 2020, right?
