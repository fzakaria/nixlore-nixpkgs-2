From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdcat: 0.18.2 -> 0.19.0
Date: Sun, 14 Jun 2020 15:56:55 +0000
Message-ID: <90363.rc439843504@nixpkgs.nixlore.dev>
In-Reply-To: <90363.rc439843280@nixpkgs.nixlore.dev>
References: <90363@nixpkgs.nixlore.dev> <90363.rc439843280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90363#discussion_r439843504
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdcat/default.nix b/pkgs/tools/text/mdcat/default.nix
> @@ -2,19 +2,19 @@
> [...]
> +  version = "0.18.4";
>  
>    src = fetchFromGitHub {
>      owner = "lunaryorn";
>      repo = pname;
>      rev = "mdcat-${version}";
> -    sha256 = "0rbfx7951ascgd16jx0d9vcr46ca1v040dc0kfcdfisr6s9ifygw";
> +    hash = "sha256-ifNKRZqG+Sy1q0xeHhA+Vl8EYnSyM1WbRmVEnCZgfjk=";

I'm not sure - I'm using `nixFlakes` locally and that's what it outputs - not sure how to change that.
