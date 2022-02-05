From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: init package and module
Date: Sat, 05 Feb 2022 05:22:59 +0000
Message-ID: <156113.rc799979268@nixpkgs.nixlore.dev>
In-Reply-To: <156113.patch.82994c7808d6@nixpkgs.nixlore.dev>
References: <156113@nixpkgs.nixlore.dev> <156113.patch.82994c7808d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156113#discussion_r799979268
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rmfakecloud/default.nix b/pkgs/servers/rmfakecloud/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "ac9c9c4838496205f5372705b36b484233754ad5";
> +    sha256 = "sha256-lSRLuqa4LbafG4Rh0yP9FT5NIjmX9SqNdLpddy46nIk=";
> +  };
> +
> +  vendorSha256 = "sha256-kLwa5ucCzZ8MYIyiWUYIYMw7yqJ/RkmGtHgxjz1MH48=";
> +
> +  postPatch = ''
> +    # skip including the JS SPA, which is difficult to build

For what it's worth I was able to build it with the JS thingie:
http://cgit.notk.org/asmadeus/nixos-config.git/tree/pkgs/rmfakecloud/default.nix

I don't use it though so don't particularly care and will switch to this package regardless on this gets in, but it shouldn't be much different.
