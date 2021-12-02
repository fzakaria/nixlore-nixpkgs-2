From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make valgrind an optional dependency
Date: Thu, 02 Dec 2021 18:23:40 +0000
Message-ID: <147997.rc761358574@nixpkgs.nixlore.dev>
In-Reply-To: <147997.patch.f70fe3569278@nixpkgs.nixlore.dev>
References: <147997@nixpkgs.nixlore.dev> <147997.patch.f70fe3569278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147997#discussion_r761358574
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -131,6 +131,9 @@ let
>      ++ lib.optional pulseTunnelSupport libpulseaudio
>      ++ lib.optional zeroconfSupport avahi;
>  
> +    # Optional check dependency.

```suggestion
    # Valgrind is required for running one optional test
```
