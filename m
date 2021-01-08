From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gensio: 2.1.7 -> 2.2.1, ser2net: 4.2.1 -> 4.3.0
Date: Fri, 08 Jan 2021 21:40:11 +0000
Message-ID: <108808.rc554204660@nixpkgs.nixlore.dev>
In-Reply-To: <108808.patch.78dd741ec77c@nixpkgs.nixlore.dev>
References: <108808@nixpkgs.nixlore.dev> <108808.patch.78dd741ec77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108808#discussion_r554204660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gensio/default.nix b/pkgs/development/libraries/gensio/default.nix
> @@ -1,21 +1,41 @@
> [...]
>    };
>  
>    configureFlags = [
>      "--with-python=no"
>    ];
>  
> -  buildInputs = [ autoreconfHook ];
> +  buildInputs = [ autoreconfHook pkg-config ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ];
```
