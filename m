From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Elixir update
Date: Wed, 28 Jul 2021 11:17:54 +0000
Message-ID: <131769.rc678207240@nixpkgs.nixlore.dev>
In-Reply-To: <131769.patch.66a063d4ab80@nixpkgs.nixlore.dev>
References: <131769@nixpkgs.nixlore.dev> <131769.patch.66a063d4ab80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131769#discussion_r678207240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -60,15 +80,16 @@ let
>  
>        # Some packages like db_connection will use _build/shared instead of
>        # honoring the $MIX_ENV variable.
> -      for reldir in _build/{$MIX_ENV,shared}/lib/${name}/{src,ebin,priv,include} ; do
> +      for reldir in _build/{$MIX_ENV,shared}/lib/${name}/{src,ebin,priv,include};
> +      do

```suggestion
      for reldir in _build/{$MIX_ENV,shared}/lib/${name}/{src,ebin,priv,include}; do
```
