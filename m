From: "tanneberger" <tanneberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 22 Jul 2022 15:16:12 +0000
Message-ID: <180598.rc927753909@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916748846@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916748846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r927753909
X-GitHub-Login: tanneberger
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

The config he produces only supports IMAP with SSL so the imaps makes sense because its the secure version.

My suggestion would be: `The address of the secure IMAP server`.
