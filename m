From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factor-lang: quote url
Date: Fri, 26 Nov 2021 12:45:27 +0000
Message-ID: <147496.rc757471711@nixpkgs.nixlore.dev>
In-Reply-To: <147496.patch.f97b23af75be@nixpkgs.nixlore.dev>
References: <147496@nixpkgs.nixlore.dev> <147496.patch.f97b23af75be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147496#discussion_r757471711
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
> @@ -196,7 +196,7 @@ stdenv.mkDerivation {
>    };
>  
>    meta = with lib; {
> -    homepage = http://factorcode.org;
> +    homepage = "http://factorcode.org";

```suggestion
    homepage = "https://factorcode.org/";
```
