From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Mon, 13 Dec 2021 18:15:32 +0000
Message-ID: <105315.rc768006261@nixpkgs.nixlore.dev>
In-Reply-To: <105315.rc767950078@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev> <105315.rc767950078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#discussion_r768006261
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/url-bot-rs.nix b/nixos/modules/services/networking/url-bot-rs.nix
> @@ -0,0 +1,131 @@
> [...]
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = format.type;
> +      default = {};
> +      description = ''
> +        Configuration for url-bot-rs, see https://github.com/nuxeh/url-bot-rs#configuration-file-options

Thanks! Done in [`1378085` (#105315)](https://github.com/NixOS/nixpkgs/pull/105315/commits/137808582d79c2f5a2d6cfb8417da9fc76ac5869).
