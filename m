From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyafaray: 3.5.1 -> unstable-2022-09-17
Date: Fri, 23 Sep 2022 21:29:45 +0000
Message-ID: <192645.c1256695586@nixpkgs.nixlore.dev>
In-Reply-To: <192645@nixpkgs.nixlore.dev>
References: <192645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192645#issuecomment-1256695586
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could bump this package to
> 
> ```nix
> {
>   version = "unstable-2022-09-17";
> 
>   src = fetchFromGitHub {
>     owner  = "YafaRay";
>     repo   = "libYafaRay";
>     rev    = "6e8c45fb150185b3356220e5f99478f20408ee49";
>     sha256 = "sha256-UVBA1vXOuLg4RT+BdF4rhbZ6I9ySeZX0N81gh3MH84I=";
>   };
> }
> ```
> 
> so that it can be built with GCC 11.

It builds fine. Updated PR. Please review again.
