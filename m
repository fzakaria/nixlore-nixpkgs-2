From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Sat, 27 Aug 2022 13:51:37 +0000
Message-ID: <187147.rc956584614@nixpkgs.nixlore.dev>
In-Reply-To: <187147.rc956293995@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.rc956293995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r956584614
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -0,0 +1,71 @@
> [...]
> +      '';
> +    };
> +
> +    settings = lib.mkOption {
> +      type = settingsFormat.type;
> +      default = {
> +        cacheSize = mkDefault 1000;
> +      };

you could set `apply = toString` in the option definition
