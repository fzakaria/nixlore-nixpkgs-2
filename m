From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 13:37:21 +0000
Message-ID: <251687.rc1431414674@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1431390637@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1431390637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1431414674
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,213 @@
> [...]
> +      default = false;
> +    };
> +
> +    confinement = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = mdDoc ''
> +        FIXME: Enables 'confinement' (explain what it does?)

I would love to know what this is though :)
Is this some chroot kind of stuff? Is this something you've added or does this also come from upstream Cryptpad documentation?
