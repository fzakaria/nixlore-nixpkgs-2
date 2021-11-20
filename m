From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 20 Nov 2021 19:50:06 +0000
Message-ID: <144306.rc753708090@nixpkgs.nixlore.dev>
In-Reply-To: <144306@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r753708090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/graphicsmagick/default.nix b/pkgs/applications/graphics/graphicsmagick/default.nix
> @@ -15,20 +34,39 @@ stdenv.mkDerivation rec {
> [...]
>      "--with-quantum-depth=${toString quantumdepth}"
>      "--with-gslib=yes"
> +    "--with-modules"
> +    "--with-perl"
> +    "--with-threads"
>    ];
>  
>    buildInputs =

```suggestion
  buildInputs = [
```
If we format this, we might as well do this.
