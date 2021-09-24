From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Fri, 24 Sep 2021 23:44:40 +0000
Message-ID: <139174.rc715954127@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r715954127
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +            type = types.str;
> +            description = "password to connect to postgres";
> +          };
> +        };
> +        options.hostname = mkOption {
> +          type = types.str;
> +          default = null;
> +          description = ''the domain name of your instance (eg "lemmy.ml")'';

Opinion you're entirely free to ignore: Don't use this type of quoting on a single line unless you need to.
