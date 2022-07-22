From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 22 Jul 2022 15:35:15 +0000
Message-ID: <180598.rc927770625@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916748846@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916748846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r927770625
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,99 @@
> [...]
> +      };
> +
> +      host = mkOption {
> +        type = types.str;
> +        default = "[::1]";
> +        example = "mail.example.org";
> +        description = ''
> +          The imaps server's address.

I opted to use the formulation with IMAPs, I hope this is agreeable.
