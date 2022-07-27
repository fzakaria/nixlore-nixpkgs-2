From: "Craftzman7" <Craftzman7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ctop: init
Date: Wed, 27 Jul 2022 00:09:20 +0000
Message-ID: <183032.rc930508797@nixpkgs.nixlore.dev>
In-Reply-To: <183032.rc930476625@nixpkgs.nixlore.dev>
References: <183032@nixpkgs.nixlore.dev> <183032.rc930476625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183032#discussion_r930508797
X-GitHub-Login: Craftzman7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ctop.nix b/nixos/modules/programs/ctop.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [
> +      cfg.package
> +    ];
> +  };

Mainly to see if anyone else wants to say anything on it. I'll most likely end up closing it.
