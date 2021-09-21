From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/htop: add module
Date: Tue, 21 Sep 2021 19:29:58 +0000
Message-ID: <138811.rc713355775@nixpkgs.nixlore.dev>
In-Reply-To: <138811.rc713336340@nixpkgs.nixlore.dev>
References: <138811@nixpkgs.nixlore.dev> <138811.rc713336340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138811#discussion_r713355775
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

Yes. What's the meaning? It doesn't apply for global config, it doesn't seem to write there. I tested.
