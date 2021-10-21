From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord,discord-ptb,discord-canary: added variant with Wayland support
Date: Thu, 21 Oct 2021 21:12:03 +0000
Message-ID: <142031.rc734049598@nixpkgs.nixlore.dev>
In-Reply-To: <142031.patch.01aff6d19f65@nixpkgs.nixlore.dev>
References: <142031@nixpkgs.nixlore.dev> <142031.patch.01aff6d19f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142031#discussion_r734049598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33007,16 +33007,34 @@ with pkgs;
> [...]
> +  };
> +
>    discord-canary = import ../applications/networking/instant-messengers/discord {
>      branch = "canary";
>      inherit pkgs;
>    };
>  
> +  discord-canary-wayland = import ../applications/networking/instant-messengers/discord {

This approach is inconvenient and requires you to change packages when switching between wayland and xorg.
