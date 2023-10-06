From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add `extraConfig` option
Date: Fri, 06 Oct 2023 14:25:25 +0000
Message-ID: <258189.rc1348794051@nixpkgs.nixlore.dev>
In-Reply-To: <258189@nixpkgs.nixlore.dev>
References: <258189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258189#discussion_r1348794051
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -37,6 +37,20 @@ let
>            See <https://github.com/rvaiya/keyd> how to configure.
>          '';
>        };
> +
> +      extraConfig = mkOption {
> +        type = types.str;

Is `types.lines` better because many definitions can be merged?
