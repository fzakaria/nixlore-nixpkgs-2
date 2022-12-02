From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.3.9 -> 4.1.1
Date: Fri, 02 Dec 2022 01:10:30 +0000
Message-ID: <203869.rc1037700734@nixpkgs.nixlore.dev>
In-Reply-To: <203869.patch.9722f8221842@nixpkgs.nixlore.dev>
References: <203869@nixpkgs.nixlore.dev> <203869.patch.9722f8221842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203869#discussion_r1037700734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
> @@ -1,18 +1,46 @@
> [...]
>  , enableMetadata ? false
>  , enableMpris ? stdenv.isLinux
> +, enableDbus ? stdenv.isLinux
> +, enableSoxr ? true
> +, enableLibdaemon ? false
>  }:
>  
>  with lib;

```suggestion
```
would be nice if we can eliminate this and just use lib. or with more locally
