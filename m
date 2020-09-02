From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum, nixos/flarum: init at 0.1.0-beta.13
Date: Wed, 02 Sep 2020 00:36:09 +0000
Message-ID: <96869.rc481506975@nixpkgs.nixlore.dev>
In-Reply-To: <96869.rc480606313@nixpkgs.nixlore.dev>
References: <96869@nixpkgs.nixlore.dev> <96869.rc480606313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96869#discussion_r481506975
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
> @@ -0,0 +1,95 @@
> [...]
> +      domain = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        example = "forum.example.com";
> +        description = "Domain to serve on.";
> +      };
> +
> +      installPath = mkOption {

Unfortunately, the software needs to reside in a writable file system location.
