From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.1.0 -> 0.1.2
Date: Sun, 23 Jan 2022 03:10:38 +0000
Message-ID: <156086.rc790208401@nixpkgs.nixlore.dev>
In-Reply-To: <156086.patch.9a8e79033bc1@nixpkgs.nixlore.dev>
References: <156086@nixpkgs.nixlore.dev> <156086.patch.9a8e79033bc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156086#discussion_r790208401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -55,10 +40,9 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  /*
> -    Builder patch install dir into river to get default config
> -    When installFlags is removed, river becomes half broken.
> -    See https://github.com/ifreund/river/blob/7ffa2f4b9e7abf7d152134f555373c2b63ccfc1d/river/main.zig#L56
> +  /* Builder patch install dir into river to get default config
> +     When installFlags is removed, river becomes half broken.
> +     See https://github.com/ifreund/river/blob/7ffa2f4b9e7abf7d152134f555373c2b63ccfc1d/river/main.zig#L56

```suggestion
     See https://github.com/riverwm/river/blob/7ffa2f4b9e7abf7d152134f555373c2b63ccfc1d/river/main.zig#L56
```
