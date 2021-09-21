From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/htop: add module
Date: Tue, 21 Sep 2021 20:18:50 +0000
Message-ID: <138811.rc713387995@nixpkgs.nixlore.dev>
In-Reply-To: <138811.patch.a425421e28e3@nixpkgs.nixlore.dev>
References: <138811@nixpkgs.nixlore.dev> <138811.patch.a425421e28e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138811#discussion_r713387995
X-GitHub-Login: aanderse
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

We call this `settings` by convention.
