From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Mon, 09 Jan 2023 16:24:06 +0000
Message-ID: <209725.rc1064830040@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064319434@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064319434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064830040
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cookbook.nix b/nixos/modules/services/web-apps/cookbook.nix
> @@ -0,0 +1,116 @@
> [...]
> +      default-language = mkOption {
> +        type = types.str;
> +        description = mdDoc "Default language to use when users first navigate to the service";
> +        default = "en";
> +      };
> +      recipes = mkOption {
> +        type = types.path;
> +        description = mdDoc "Path to the folder containing the recipes";

Good point, thanks
