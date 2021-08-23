From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/distccd: init
Date: Mon, 23 Aug 2021 09:06:27 +0000
Message-ID: <135182.rc693794760@nixpkgs.nixlore.dev>
In-Reply-To: <135182.patch.58a40e05b2cd@nixpkgs.nixlore.dev>
References: <135182@nixpkgs.nixlore.dev> <135182.patch.58a40e05b2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135182#discussion_r693794760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -350,6 +350,7 @@ in
>        # shadow = 318; # unused
>        hqplayer = 319;
>        moonraker = 320;
> +      distcc = 321;

Can't we use dynamic user?
