From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support virtual Nintendo Switch Pro controllers in joycond
Date: Sat, 02 Oct 2021 04:27:51 +0000
Message-ID: <139502.rc720624287@nixpkgs.nixlore.dev>
In-Reply-To: <139502.patch.d677a0d3257f@nixpkgs.nixlore.dev>
References: <139502@nixpkgs.nixlore.dev> <139502.patch.d677a0d3257f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139502#discussion_r720624287
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/joycond/default.nix b/pkgs/os-specific/linux/joycond/default.nix
> @@ -1,14 +1,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "DanielOgorchock";
>      repo = "joycond";
> -    rev = "2d3f553060291f1bfee2e49fc2ca4a768b289df8";
> -    sha256 = "0dpmwspll9ar3pxg9rgnh224934par8h8bixdz9i2pqqbc3dqib7";
> +    rev = "f9a66914622514c13997c2bf7ec20fa98e9dfc1d";
> +    sha256 = "sha256-quw7yBHDDZk1+6uHthsfMCej7g5uP0nIAqzvI6436B8=";

According to [Using hid-nintendo pro controller with Steam Games (with joycond)](https://wiki.archlinux.org/title/Gamepad#Using_hid-nintendo_pro_controller_with_Steam_Games_(with_joycond)) we need to use a version of `joycond` with [this commit](https://github.com/DanielOgorchock/joycond/commit/e31db38eeae14c63331ea8dae972e3873d7ff6fa) for virtual controller support to work. 

Unfortunately `unstable-2021-03-27` is too old.
