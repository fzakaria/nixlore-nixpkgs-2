From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Mon, 09 Oct 2023 16:42:51 +0000
Message-ID: <259629.rc1350543132@nixpkgs.nixlore.dev>
In-Reply-To: <259629.rc1349762941@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.rc1349762941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1350543132
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/smuview/default.nix b/pkgs/applications/science/electronics/smuview/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, libzip
> +, libftdi1
> +, hidapi
> +, glibmm
> +, python3
> +, qtsvg
> +, qwt
> +, qttools

I looked into the [building guide](https://sigrok.org/wiki/Building#SmuView) for the dependencies, but I guess they might be outdated as well.

I'll remove them.
