From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: 0.6.13 -> 0.6.14
Date: Wed, 24 Nov 2021 23:27:33 +0000
Message-ID: <144235.rc756478917@nixpkgs.nixlore.dev>
In-Reply-To: <144235.rc747538297@nixpkgs.nixlore.dev>
References: <144235@nixpkgs.nixlore.dev> <144235.rc747538297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144235#discussion_r756478917
X-GitHub-Login: SuperSandro2000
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

> Is it better to merge prePatch with postPatch?

yes

> If it is - why?

If a patch touches setup.cfg it would now fail to apply.
