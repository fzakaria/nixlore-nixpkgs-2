From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.3.9 -> 4.1.1
Date: Sat, 21 Jan 2023 17:37:16 +0000
Message-ID: <203869.rc1083314932@nixpkgs.nixlore.dev>
In-Reply-To: <203869.patch.9722f8221842@nixpkgs.nixlore.dev>
References: <203869@nixpkgs.nixlore.dev> <203869.patch.9722f8221842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203869#discussion_r1083314932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
> @@ -1,35 +1,73 @@
> [...]
> +    libgcrypt
> +    libuuid
> +    ffmpeg
> +    unixtools.xxd
> +  ]
> +  ++ optional stdenv.isLinux glib;
>  
>    prePatch = ''

```suggestion
  postPatch = ''
```
