From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xserver exclude packages
Date: Mon, 11 Apr 2022 13:43:26 +0000
Message-ID: <168194.rc847343438@nixpkgs.nixlore.dev>
In-Reply-To: <168194.rc847303696@nixpkgs.nixlore.dev>
References: <168194@nixpkgs.nixlore.dev> <168194.rc847303696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168194#discussion_r847343438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -194,6 +194,21 @@ rec {
>        (( ! $inherit_errexit_enabled )) && shopt -u inherit_errexit
>      '';
>  
> +  /* Remove packages of packagesToRemove from packages, based on their names

I added a little note. If you have some ideas on how to improve it, feel free to do so but I want to get this merged some time soon to remove xterm again on my system.
