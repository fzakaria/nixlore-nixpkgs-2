From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 25 Oct 2023 13:32:46 +0000
Message-ID: <231951.rc1371771441@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1371767721@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1371767721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1371771441
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -297,6 +297,19 @@ rec {
> [...]
>  
> +  #
> +  # UEFI
> +  #
> +
> +  # FIXME: this system double data may be disputed.
> +  x86_64-pc-windows-msvc = {
> +    config = "x86_64-pc-windows-msvc";

Gotcha.
