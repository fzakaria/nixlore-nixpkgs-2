From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: 0.6.13 -> 0.6.14
Date: Mon, 22 Nov 2021 17:07:24 +0000
Message-ID: <144235.rc754476439@nixpkgs.nixlore.dev>
In-Reply-To: <144235.rc747538297@nixpkgs.nixlore.dev>
References: <144235@nixpkgs.nixlore.dev> <144235.rc747538297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144235#discussion_r754476439
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
> @@ -7,13 +7,13 @@
> [...]
>      owner = "janeczku";
>      repo = "calibre-web";
>      rev = version;
> -    sha256 = "sha256-zU7ujvFPi4UaaEglIK3YX3TJxBME35NEKKblnJRt0tM=";
> +    sha256 = "sha256-rR5pUB3A0WNQxq7ZJ6ykua7hMlzs49aMmVbBUOkOVfA=";
>    };
>  
>    prePatch = ''

Everything still works when I do `postPatch`. But I already have a `postPatch` block here which moves a couple of files around to satisfy setuptools.

@SuperSandro2000 Is it better to merge `prePatch` with `postPatch`? If it is - why?
