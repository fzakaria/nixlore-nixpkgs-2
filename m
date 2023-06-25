From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.5.2 -> 0.6.6
Date: Sun, 25 Jun 2023 15:59:12 +0000
Message-ID: <238693.rc1241227198@nixpkgs.nixlore.dev>
In-Reply-To: <238693.patch.0e1992f5e198@nixpkgs.nixlore.dev>
References: <238693@nixpkgs.nixlore.dev> <238693.patch.0e1992f5e198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238693#discussion_r1241227198
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ast-grep/default.nix b/pkgs/development/tools/misc/ast-grep/default.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "0.6.6";
>  
>    src = fetchFromGitHub {
>      owner = "ast-grep";
>      repo = "ast-grep";
> -    rev = "v${version}";
> -    hash = "sha256-4bslw+BADUQO9cUCEYZ1U4eRdr/2652Shty+NVY0ZYI=";
> +    rev = version;

Thanks for this fix – when I put the derivation together initially, it seemed as though each release had tags in both formats, so I went with the more-common `v`-prefixed format. The releases now appear to have standardised without the prefix.
