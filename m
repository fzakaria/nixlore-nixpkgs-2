From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord,discord-ptb,discord-canary: added variant with Wayland support
Date: Fri, 22 Oct 2021 11:56:56 +0000
Message-ID: <142031.rc734475576@nixpkgs.nixlore.dev>
In-Reply-To: <142031.rc734049598@nixpkgs.nixlore.dev>
References: <142031@nixpkgs.nixlore.dev> <142031.rc734049598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142031#discussion_r734475576
X-GitHub-Login: jmc-figueira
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

Would the approach suggested [here](https://github.com/NixOS/nixpkgs/pull/142042#discussion_r731316394) be preferable?
