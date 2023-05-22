From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.12.0 -> 0.12.1
Date: Mon, 22 May 2023 12:57:11 +0000
Message-ID: <233388.rc1200481235@nixpkgs.nixlore.dev>
In-Reply-To: <233388.patch.a0765981b7c2@nixpkgs.nixlore.dev>
References: <233388@nixpkgs.nixlore.dev> <233388.patch.a0765981b7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233388#discussion_r1200481235
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/alacritty/default.nix b/pkgs/applications/terminal-emulators/alacritty/default.nix
> @@ -49,16 +49,16 @@ let
> [...]
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-2MiFsOZpAlDVC4h3m3HHlMr2ytL/z47vrTwUMoHdegI=";
> +    hash = "sha256-jw66pBKIhvvaQ+Q6tDV6i7ALa7Z0Pw7dp6gAVPqy5bs=";
>    };
>  
> -  cargoSha256 = "sha256-4liPfNJ2JGniz8Os4Np+XSXCJBHND13XLPWDy3Gc/F8=";
> +  cargoSha256 = "sha256-rDcNliuUDGsd4VA2H9k+AiJTf1ylmFyqCUzxwCtM3T8=";

@wahjava I think this is a good opportunity to replace `cargoSha256` with `cargoHash`:

```suggestion
  cargoHash = "sha256-rDcNliuUDGsd4VA2H9k+AiJTf1ylmFyqCUzxwCtM3T8=";
```
