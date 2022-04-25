From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtmux: 0.10.3 -> 0.11.0, tmuxp: 1.9.2 -> 1.11.0
Date: Mon, 25 Apr 2022 19:21:14 +0000
Message-ID: <170276.rc857952347@nixpkgs.nixlore.dev>
In-Reply-To: <170276.patch.d695c35d0453@nixpkgs.nixlore.dev>
References: <170276@nixpkgs.nixlore.dev> <170276.patch.d695c35d0453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170276#discussion_r857952347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libtmux/default.nix b/pkgs/development/python-modules/libtmux/default.nix
> @@ -8,14 +8,14 @@
> [...]
>      owner = "tmux-python";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256:0syj8m4x2mcq96b76b7h75dsmcai22m15pfgkk90rpg7rp6sn772";
> +    hash = "sha256-QbKqS40la6UGZENyGEw5kXigzexp3q7ff43fKlQ9GqE=";
>    };
>  
>    nativeBuildInputs = [

Please dont use pkgs as an input.
