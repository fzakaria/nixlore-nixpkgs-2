From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Sun, 06 Mar 2022 20:53:56 +0000
Message-ID: <161158.rc820285687@nixpkgs.nixlore.dev>
In-Reply-To: <161158.patch.8a1235f77511@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.patch.8a1235f77511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r820285687
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -64,6 +64,30 @@
>  } @args:
>  
>  let
> +  # This is a function from parsed platforms (like
> +  # stdenv.hostPlatform.parsed) to parsed platforms.
> +  makeStaticParsedPlatform = parsed:

```suggestion
  makeMuslParsedPlatform = parsed:
```
Thanks for factoring this out! I wasn't aware of the duplication.
