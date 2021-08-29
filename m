From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/distccd: init
Date: Sun, 29 Aug 2021 09:06:30 +0000
Message-ID: <135182.rc697983008@nixpkgs.nixlore.dev>
In-Reply-To: <135182.rc693794760@nixpkgs.nixlore.dev>
References: <135182@nixpkgs.nixlore.dev> <135182.rc693794760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135182#discussion_r697983008
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -350,6 +350,7 @@ in
>        # shadow = 318; # unused
>        hqplayer = 319;
>        moonraker = 320;
> +      distcc = 321;

No, otherwise you can't combine it with ccache, sadly.
