From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Mon, 23 Oct 2023 15:43:09 +0000
Message-ID: <247256.rc1368893896@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1337876605@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1337876605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1368893896
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -101,85 +140,130 @@ in
> [...]
> +        '';
> +      };
> +
> +      #        Implementation Notes
> +      # this approach is needed because if the whole
> +      # folder is passed through then it become immutable,
> +      # and /etc/xrdp is also used to store the secrets
> +      # generated at first run

I joined the lines then used neovim's `gqq` command to auto break lines
