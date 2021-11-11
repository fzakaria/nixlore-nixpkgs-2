From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: 0.6.13 -> 0.6.14
Date: Thu, 11 Nov 2021 14:20:23 +0000
Message-ID: <144235.rc747538297@nixpkgs.nixlore.dev>
In-Reply-To: <144235.patch.2f5b33af2db3@nixpkgs.nixlore.dev>
References: <144235@nixpkgs.nixlore.dev> <144235.patch.2f5b33af2db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144235#discussion_r747538297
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

```suggestion
  postPatch = ''
```

Do these still patch?
