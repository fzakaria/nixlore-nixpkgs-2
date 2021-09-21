From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/htop: add module
Date: Tue, 21 Sep 2021 19:46:11 +0000
Message-ID: <138811.rc713366437@nixpkgs.nixlore.dev>
In-Reply-To: <138811.rc713336340@nixpkgs.nixlore.dev>
References: <138811@nixpkgs.nixlore.dev> <138811.rc713336340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138811#discussion_r713366437
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/htop.nix b/nixos/modules/programs/htop.nix
> @@ -0,0 +1,58 @@
> [...]
> +      description = ''
> +        The htop package that should be used.
> +      '';
> +    };
> +
> +    enable = mkEnableOption "htop process monitor";
> +
> +    config = mkOption {

It's possible to copy-and-paste things from htop userconfig after setting them in the ui. That's how I did it. Maybe could extend the example to include all the default parameters.
