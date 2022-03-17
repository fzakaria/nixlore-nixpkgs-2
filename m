From: "jx11r" <jx11r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: add more options to qtile
Date: Thu, 17 Mar 2022 16:22:11 +0000
Message-ID: <161087.rc829245021@nixpkgs.nixlore.dev>
In-Reply-To: <161087.rc829217006@nixpkgs.nixlore.dev>
References: <161087@nixpkgs.nixlore.dev> <161087.rc829217006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161087#discussion_r829245021
X-GitHub-Login: jx11r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
> @@ -1,25 +1,59 @@
> [...]
> +          Qtile package to use.
> +        '';
> +      };
> +
> +      configFile = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        defaultText = literalExpression "~/.config/qtile/config.py";

Hmm... the default configuration is there, although I can specify it in the description again.
