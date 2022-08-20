From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Sat, 20 Aug 2022 14:02:07 +0000
Message-ID: <187147.rc950699058@nixpkgs.nixlore.dev>
In-Reply-To: <187147.rc949659495@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.rc949659495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r950699058
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -0,0 +1,82 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      example = true;
> +      description = mdDoc ''
> +        If `true` allow the server to be connected from anywhere,
> +        otherwise only from the computer it was started from.
> +      '';
> +    };

Should I add  `mdDoc` as above?
