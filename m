From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 08 Jul 2022 14:23:15 +0000
Message-ID: <180598.rc916868175@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916748846@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916748846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r916868175
X-GitHub-Login: Ma27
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

I think that `imaps` was actually reasonable to state that this only works with that.
